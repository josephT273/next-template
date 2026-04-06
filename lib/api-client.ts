import axios from 'axios';

export const http = axios.create({
    baseURL: `${process.env.BETTER_AUTH_URL}/api`,
    headers: {
        "Content-Type": "application/json"
    },
    withCredentials: true
})

http.interceptors.response.use(
    (response) => response,
    (error) => Promise.reject(new Error(error)),
)