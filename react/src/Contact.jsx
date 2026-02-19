import './Contact.css';
import Footer from './Footer';
import Header from './Header';

function Contact(){
    return(
        <>
        <Header></Header>
            <div className="hero">
                <h1>Contact Us</h1>
                <p>We would love to hear from you. Get in touch today!</p>
            </div>

            <section className="contact-section">
                <div className="contact-container">

                    <div className="contact-info">
                        <h3>Get In Touch</h3>
                        <p><strong>Email:</strong> support@kapilup.com</p>
                        <p><strong>Phone:</strong> +91 98765 43210</p>
                        <p><strong>Address:</strong> KapilUp Learning Hub, India</p>
                        <p>
                            Have questions about our courses? Need help choosing 
                            the right program? Our team is here to help you succeed.
                        </p>
                    </div>

                    <div className="contact-form">
                        <h3>Send Message</h3>
                        <form>
                            <input type="text" placeholder="Your Name" required />
                            <input type="email" placeholder="Your Email" required />
                            <input type="text" placeholder="Subject" />
                            <textarea rows="5" placeholder="Your Message" required></textarea>
                            <button type="submit">Send Message</button>
                        </form>
                    </div>

                </div>
                
            </section>
            <Footer></Footer>
        </>
    )
}

export default Contact;
