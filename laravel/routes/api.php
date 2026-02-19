<?php

use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;


//Register Login

Route::POST('register', [UserController::class, 'register']);
Route::POST('login', [UserController::class, 'login']);
Route::post('/logout', [UserController::class, 'logout']);

//home content 
Route::post('/contentAdd', [UserController::class, 'contentAdd']);
Route::get('contentView', [UserController::class, 'contentView']);
Route::post('contentEdit/{id}', [UserController::class, 'contentEdit']);
Route::delete('contentDelete/{id}', [UserController::class, 'contentDelete']);
Route::get('contentShow/{id}', [UserController::class, 'contentShow']);

//home course
Route::post('pcourseAdd', [UserController::class, 'pcourseAdd']);
Route::get('pcourseView', [UserController::class, 'pcourseView']);

//about page
Route::get('AdminAboutView', [UserController::class, 'AdminAboutView']);
Route::post('AdminAboutAdd', [UserController::class, 'AdminAboutAdd']);
Route::post('AdminAboutUpdate/{id}', [UserController::class, 'AdminAboutUpdate']);
Route::get('AdminAboutShow/{id}', [UserController::class, 'AdminAboutShow']);
