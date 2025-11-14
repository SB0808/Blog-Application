import { Module } from '@nestjs/common';
import { BlogsController } from './blogs.controller';
import { BlogService } from './blogs.service';
import { PrismaModule } from 'src/prisma/prisma.module';   // <--- IMPORT THIS
import { RolesGuard } from '@Common';

@Module({
  imports: [
    PrismaModule,  
  ],
  controllers: [BlogsController],
  providers: [BlogService, RolesGuard],
})
export class BlogModule {}
