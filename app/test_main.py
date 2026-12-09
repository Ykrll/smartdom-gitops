import threading
import unittest
import urllib.request
from http.server import HTTPServer

import main


class TestRules(unittest.TestCase):
    def test_root_returns_version(self):
        srv = HTTPServer(("127.0.0.1", 0), main.Handler)
        threading.Thread(target=srv.serve_forever, daemon=True).start()
        url = f"http://127.0.0.1:{srv.server_port}/"
        self.assertEqual(urllib.request.urlopen(url).read().decode(), main.VERSION)
        srv.shutdown()


if __name__ == "__main__":
    unittest.main()
