<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Event;

class Posts extends Model
{
public function Events()
{
    return $this->hasMany(Event::class);
}
}
