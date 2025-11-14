import { Injectable } from '@nestjs/common';
import { NotFoundException, ForbiddenException } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { CreateBlogDto } from './dto/create-blog.dto';
import { UpdateBlogDto } from './dto/update-blog.dto';
@Injectable()
export class BlogService {
  constructor(private prisma: PrismaService) {}

  async create(userId: number, dto: CreateBlogDto) {
  const slug = dto.title
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/(^-|-$)+/g, '');

  return this.prisma.blog.create({
    data: {
      title: dto.title,
      content: dto.content,
      published: dto.published ?? false,
      slug: slug,             
      authorId: userId,
    },
  });
}

  async update(userId: number, blogId: number, dto: UpdateBlogDto, isAdmin: boolean) {
    const blog = await this.prisma.blog.findUnique({ where: { id: blogId }});
    if (!blog) throw new NotFoundException('Blog not found');
    if (!isAdmin && blog.authorId !== userId) throw new ForbiddenException('Not owner');
    return this.prisma.blog.update({ where: { id: blogId }, data: dto });
  }

  async delete(blogId: number) {
    // Only called by Admin guard + controller
    return this.prisma.blog.delete({ where: { id: blogId }});
  }

  async findAll() {
    return this.prisma.blog.findMany({ include: { author: { select: { id: true, firstname: true, lastname:true, email: true }}}});
  }

  async findOne(id: number) {
    return this.prisma.blog.findUnique({ where: { id }, include: { author: true }});
  }
}