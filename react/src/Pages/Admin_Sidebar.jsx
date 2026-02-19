import { useNavigate, Navigate, NavLink } from "react-router-dom";

function Admin_Sidebar(){
const navigate = useNavigate();
    // ✅ Logout function
  const handleLogout = async () => {
    try {
      await fetch("http://localhost:8000/api/logout", {
        method: "POST",
      });

      localStorage.removeItem("authToken");
      navigate("/login");

    } catch (error) {
      console.error("Logout Error:", error);
    }
  };


    return(
        <>
          {/* Sidebar */}
      <div className="sidebar">
        <h2 className="logo">AdminPanel</h2>
        <ul className="menu">
           <NavLink to="/admin"><li>Dashboard</li></NavLink>
         <li><NavLink to="../Admin_about">About</NavLink></li> 
           <li><NavLink to="../Admin_Home_content">Home Content</NavLink></li> 
          
         
          <li onClick={handleLogout} className="logout">Logout</li>
        </ul>
      </div>

        </>
    )
}


export default Admin_Sidebar;