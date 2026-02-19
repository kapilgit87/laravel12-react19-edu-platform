<?php

namespace App\Http\Controllers;

use App\Models\content;
use App\Models\pcourse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\About;

class UserController extends Controller
{

    public function register(Request $req)
    {
        $validate = Validator::make($req->all(), [
            "name" => "required|max:30|min:2",
            "email" => "required|email",
            "password" => "required|min:3"
        ]);


        if ($validate->fails()) {
            return response()->json([
                "messeage" => "Record Not added",
                "Status" => FALSE,
            ]);
        }
        $data = new User();
        $data->name = $req->input('name');
        $data->email = $req->input('email');
        $data->password = Hash::make($req->input('password'));
        $result = $data->save();

        if ($result) {
            return response()->json([
                "Messeage" => "Record Added Succesfully",
                "Status" => TRUE,
                "token" => $data->createToken("abc")->plainTextToken,
                "Name" => $data->name,
                "Email" => $data->email
            ]);
        }
    }


    public function login(Request $req)
    {

        $validator = Validator::make($req->all(), [
            'email' => 'required|email',
            'password' => 'required'
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => $validator->errors()
            ], 422);
        }


        $credentials = $req->only('email', 'password');

        if (!Auth::attempt($credentials)) {
            return response()->json([
                "Messeage" => "InvalidDeatils",
                "Status" => FALSE,
            ]);
        }
        $data = Auth::user();
        return response()->json([
            "message" => "Successfully Login",
            "status" => true,
            "name" => $data->name,
            "email" => $data->email,
            "token" => $data->createToken("abc")->plainTextToken
        ]);
    }

    function logout()
    {
        Auth::logout();
    }


    //Home content table
    function contentAdd(Request $req)
    {
        $validator = Validator::make($req->all(), [
            'heading' => 'required',
            'paragraph' => 'required',
        ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }

        $data = new content();
        $data->heading = $req->input('heading');
        $data->paragraph = $req->input('paragraph');

        if ($req->hasFile('image')) {

            $file = $req->file('image');
            $filename = time() . "_" . $file->getClientOriginalName();
            $file->move(public_path('content'), $filename);

            $data->image = 'content/' . $filename;
        }

        if ($data->save()) {
            return response()->JSON([
                "Message" => "Data Added Succefully..",
                "Status" => TRUE
            ]);
        }
    }

    //home content view
    function contentView(Request $req)
    {
        $data = content::all();
        return $data;
    }

    //home content edit 

    //Home content table
    function contentEdit(Request $req)
    {
        $validator = Validator::make($req->all(), [
            'heading' => 'required',
            'paragraph' => 'required',
        ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }

        $data = content::find($req->id);
        $data->heading = $req->input('heading');
        $data->paragraph = $req->input('paragraph');

        if ($req->hasFile('image')) {

            $file = $req->file('image');
            $filename = time() . "_" . $file->getClientOriginalName();
            $file->move(public_path('content'), $filename);

            $data->image = 'content/' . $filename;
        }

        if ($data->save()) {
            return response()->JSON([
                "Message" => "Data Added Succefully..",
                "Status" => TRUE
            ]);
        }
    }


    //home content delete

    function contentDelete(Request $req)
    {
        $data = content::find($req->id);
        $data->delete();
    }

    function contentShow(Request $req)
    {
        $data = content::find($req->id);
        return $data;
    }





    //popular couses

    function pcourseAdd(Request $req)
    {
        $validator = Validator::make($req->all(), [
            'heading' => 'required',
            'paragraph' => 'required',
            'price' => 'required'
        ]);

        if ($validator->fails()) {
            return response()->json($validator->errors(), 422);
        }

        $data = new pcourse();
        $data->heading = $req->input('heading');
        $data->paragraph = $req->input('paragraph');
        $data->price = $req->input('price');

        if ($req->hasFile('image')) {
            $file = $req->file('image');
            $filename = time() . "_" . $file->getClientOriginalName();
            $file->move(public_path('course'), $filename);
            $data->image = 'course/' . $filename;
        }

        if ($data->save()) {
            return response()->JSON([
                "Message" => "Data Added Succefully..",
                "Status" => TRUE
            ]);
        }
    }

    function pcourseView()
    {
        $data = pcourse::all();
        return $data;
    }

    function AdminAboutView()
    {
        return $data = About::all();
    }

    function AdminAboutAdd(Request $req)
    {

        // ✅ Validation
        $validate = Validator::make($req->all(), [
            "heading" => "required",
            "paragraph" => "required"
        ]);

        if ($validate->fails()) {
            return response()->json([
                "Message" => "Invalid data.",
                "Errors" => $validate->errors()
            ], 422);
        }

        // ✅ New About Record
        $about = new About();
        $about->heading = $req->heading;
        $about->paragraph = $req->paragraph;

        // ✅ Image Upload
        if ($req->hasFile('image')) {
            $file = $req->file('image');
            $filename = time() . "_" . $file->getClientOriginalName();
            $file->move(public_path('about'), $filename);
            $about->image = 'about/' . $filename;
        }

        // ✅ Save Record
        if ($about->save()) {
            return response()->json([
                "Message" => "Record Added Successfully."
            ]);
        } else {
            return response()->json([
                "Message" => "Failed to add record."
            ], 500);
        }
    }


    function AdminAboutUpdate(Request $req, $id)
    {

        $validate = Validator::make($req->all(), [
            "heading" => "required",
            "paragraph" => "required"
        ]);

        if ($validate->fails()) {
            return response()->json([
                "Message" => "Invalid data.",
                "Errors" => $validate->errors()
            ], 422);
        }

        $about = About::find($id);
        if (!$about) {
            return response()->json([
                "Message" => "Record not found."
            ], 404);
        }

        $about->heading = $req->heading;
        $about->paragraph = $req->paragraph;

        if ($req->hasFile('image')) {
            $file = $req->file('image');
            $filename = time() . "_" . $file->getClientOriginalName();
            $file->move(public_path('about'), $filename);
            $about->image = 'about/' . $filename;
        }

        if ($about->save()) {
            return response()->json([
                "Message" => "Record updated successfully."
            ]);
        } else {
            return response()->json([
                "Message" => "Failed to update record."
            ], 500);
        }
    }




    function AdminAboutShow(Request $req, $id)
    {
        $about = About::find($id);
        if (!$about) {
            return response()->json([
                "Message" => "Record not found."
            ], 404);
        }
        return response()->json($about);
    }
}
