import { Controller, Post, Body, UseGuards, Request } from '@nestjs/common';
import { JwtAuthGuard } from '@Common';
import { RolesGuard } from 'src/common/guards/roles.guard';
import { Roles } from 'src/common/decorators/roles.decorator';
import { CreateBlogDto } from './dto/create-blog.dto';
import { BlogService } from './blogs.service';
import { Request as ExpressRequest } from 'express';

interface AuthRequest extends ExpressRequest {
  user: {
    id: number;
    email: string;
    role: string;
  };
}

@Controller('blogs')
export class BlogsController {
  constructor(private blogsService: BlogService) {}

  @Post()
  @UseGuards(JwtAuthGuard, RolesGuard)
  @Roles('AUTHOR', 'ADMIN')
  create(@Request() req: AuthRequest, @Body() dto: CreateBlogDto) {
    return this.blogsService.create(req.user.id, dto);
  }
}
