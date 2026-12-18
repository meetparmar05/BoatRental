using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BoatRental.Helpers
{
    public class Utils
    {
        // Check if the file extension is valid
        public static bool IsValidExtension(string fileName)
        {
            bool isValid = false;
            string[] validExtensions = { ".jpg", ".png", ".jpeg" };
            foreach (string extension in validExtensions)
            {
                if (fileName.EndsWith(extension, StringComparison.OrdinalIgnoreCase))
                {
                    isValid = true;
                    break;
                }
            }
            return isValid;
        }

        // Get the image URL or return a default image if URL is missing
        public static string GetImageUrl(object url)
        {
            if (url == null || string.IsNullOrEmpty(url.ToString()) || url == DBNull.Value)
            {
                return "../Images/default_image.png"; // Default image path
            }
            return $"../{url.ToString()}"; // Dynamically constructed image path
        }
    }
}