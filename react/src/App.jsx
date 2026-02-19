


import { Routes,Route } from 'react-router-dom'
import Home from './Home'
import Login from './Login'
import About from './About'
import Service from './Service'
import Contact from './Contact'
import Register from './Register'
import Dashboard from './Pages/Dashboard'

import Admin_Home_content from './Pages/Admin_Home_content'
import Admin_About from './Pages/Admin_About'
import Enroll from './Enroll'
import BuyNow from './BuyNow'
import Cart from './Cart'


function App() {

  return (
    <>

    <Routes>
      <Route path='/' element={<Home></Home>}></Route>
   <Route path='/Login' element={<Login></Login>}></Route>
   <Route path='/' element={<Home></Home>}></Route>
    <Route path='/about' element={<About></About>}></Route>
     <Route path='/Service' element={<Service></Service>}></Route>
      <Route path='/Contact' element={<Contact></Contact>}></Route>
      <Route path='/register' element={<Register></Register>}></Route>
      <Route path="/admin" element={<Dashboard />} />
  <Route path="/admin_about" element={<Admin_About></Admin_About>} />
  <Route path='/Admin_Home_content' element={<Admin_Home_content></Admin_Home_content>} />
  <Route path='/Enroll' element={<Enroll></Enroll>} />
  <Route path='BuyNow' element={<BuyNow></BuyNow>} />
  <Route path='Cart' element={<Cart></Cart>} />
    </Routes>
   
    </>
  )
}

export default App
