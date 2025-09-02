import axios from "axios";
const axoisInstance = axios.create({
    // baseURL: 'https://boidekho.onrender.com/api/v1/boikini',
    baseURL: process.env.REACT_APP_base_url,
});

export default axoisInstance;