<?php

use App\Http\Controllers\PortalController;
use Illuminate\Support\Facades\Route;


/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/', function () {
    return view('theme::welcome');
});

Route::get('/portal/page/{slug}', [PortalController::class, 'Page']);
Route::get('/portal/{slug}', [PortalController::class, 'Portal']);

Route::group(['prefix' => 'admin'], function () {
    Voyager::routes();
});
