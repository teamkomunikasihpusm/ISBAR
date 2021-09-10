<?php

namespace App\Http\Controllers;
use App\Models\Pages;
use App\Models\Posts;
use Illuminate\Http\Request;

class PortalController extends Controller
{
    public function Page($slug)
    {
     switch($slug)
     {
       default:
       $data['pages'] = Pages::where('slug',$slug)->first();
       if($data['pages'] != null)
       {
        return View('theme::Page',$data);
       }else{
         return abort(404);
       }
       
     }
     
    }

    public function Portal($slug)
    {
     switch($slug)
     {
       case "terms":
        return view('theme::Terms');
       break;
       case "disclaimer":
        return view('theme::Disclaimer');
       break;
       case "faq":
        return View('theme::Faq');
       break; 
       case "events":
        $data['post'] = Posts::with('Events')->where('category_id',3)->get();
        return View('theme::Events',$data);
       break; 
       case "upcoming-events-details":
        $data['post'] = Posts::where(['category_id'=>4,'status'=>'PUBLISHED'])->first();
        //dd($data['post']);
        return View('theme::Upcoming',$data);
       break; 
       default:
       abort(404);
       //return View('theme::Page',$data);
     }
     
    }

}
