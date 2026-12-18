import {
    Controller,
    Body,
    Post,
    HttpCode
} from '@nestjs/common';

import { AdminService } from "../appservices/admin.service"
import { LoginDto } from "@dsomm/shared"

/**
 * Admin controller.
 */
@Controller('admin')
export class AdminController {
    constructor(
        private readonly adminService: AdminService
    ) { }

    /**
     * Login method.
     * @param body The POST bodu containing the patched activities.
     * @returns ?????
     */
    @Post('login')
    @HttpCode(200)
    login(
        @Body() body: LoginDto
    ) {
        return this.adminService.login(
            body.username,
            body.password
        );
    }
}