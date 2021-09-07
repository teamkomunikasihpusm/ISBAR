<?php

namespace App\Http\Controllers;
use App\Models\Pages;
use Illuminate\Http\Request;

class PortalController extends Controller
{
    public function Page($slug)
    {
     switch($slug)
     {
       case "faq":
        return View('theme::Faq');
       break; 
       default:
       $data['pages'] = Pages::where('slug',$slug)->first();
       return View('theme::Page',$data);
     }
     
    }
}
