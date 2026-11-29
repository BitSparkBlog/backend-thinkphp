<?php
use think\facade\Route;

Route::post('api/login', 'api/login');
Route::get('api/captcha', 'api/captcha');
Route::get('api/me', 'api/me');
Route::put('api/config/profile', 'api/saveProfile');
Route::post('api/upload/avatar', 'api/uploadAvatar');
Route::get('api/bootstrap', 'api/bootstrap');
Route::get('api/:resource', 'api/resource');
Route::get('api/:resource/:id', 'api/item');

Route::get('think', function () {
    return 'hello,ThinkPHP8!';
});

Route::get('hello/:name', 'index/hello');
