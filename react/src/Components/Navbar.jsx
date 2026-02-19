import { useState } from "react";
import { FaBell, FaUserCircle } from "react-icons/fa";

function Navbar() {
  const [open, setOpen] = useState(false);

  const handleLogout = () => {
    // yaha aap logout API call kar sakte ho
    alert("Logged out!");
  };

  return (
    <div className="bg-white shadow px-6 py-4 flex justify-between items-center">
      
      {/* Left Side - Page Title */}
      <h1 className="text-2xl font-semibold text-gray-700">
        Dashboard
      </h1>

      {/* Right Side */}
      <div className="flex items-center space-x-6">

        {/* Search Bar */}
        <input
          type="text"
          placeholder="Search..."
          className="border rounded-lg px-3 py-1 focus:outline-none focus:ring-2 focus:ring-blue-400"
        />

        {/* Notification Icon */}
        <div className="relative cursor-pointer">
          <FaBell size={20} className="text-gray-600 hover:text-blue-500" />
          <span className="absolute -top-2 -right-2 bg-red-500 text-white text-xs px-1 rounded-full">
            3
          </span>
        </div>

        {/* User Dropdown */}
        <div className="relative">
          <FaUserCircle
            size={28}
            className="text-gray-700 cursor-pointer"
            onClick={() => setOpen(!open)}
          />

          {open && (
            <div className="absolute right-0 mt-2 w-40 bg-white shadow-lg rounded-lg py-2">
              <button className="block w-full text-left px-4 py-2 hover:bg-gray-100">
                Profile
              </button>
              <button
                onClick={handleLogout}
                className="block w-full text-left px-4 py-2 hover:bg-gray-100 text-red-500"
              >
                Logout
              </button>
            </div>
          )}
        </div>

      </div>
    </div>
  );
}

export default Navbar;
