import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Playlist')),
      body: ListView(
        children: [
          _item('MoodbOOster Playlist', 'https://open.spotify.com/playlist/4cThCHGglwgL2XfwqXinzX?si=rW2oZQCoSruCMQENXdYg8w&pi=4g__1EpnQS6Yw'),
          _item('ChIiLL Playlist', 'https://open.spotify.com/playlist/343cjF6ADbN8Yz9cpHKuoP?si=JrgdMMOiQ22UNdRBwxCUSg&pi=bPEIvsiuQDKer'),
          _item('Focus On mOde Playlist', 'https://open.spotify.com/playlist/59LUwJVpBHWjxyKDDuz4Ld?si=keVjoZHRSsmc5nhWP3LK0A'),
          _item('Cool Vibe Playlist', 'https://open.spotify.com/playlist/2FHLm4lO3nOQJv0v5T5aDr?si=PWjLLn-eTJa1-_UKKkCa-Q'),
          _item('OVT Playlist', 'https://open.spotify.com/playlist/1bn6O6UpKiAV8veD4aCY9A?si=4xAu0wOpS0avn8sy9aKjPw'),
          _item('Sadly Playlist', 'https://open.spotify.com/playlist/2qBuCjKdqhz3nfUR42wUIY?si=uuhKtyP9RImDIM56UstlCg'),
          _item('Viral Playlist', 'https://open.spotify.com/playlist/4yjgdCG36M4nuIhDhFLvOQ?si=RWpENcq5Qsy-1hPvlVulvw'),
          _item('Drive Playlist', 'https://open.spotify.com/playlist/0ptXEWFVuCSw2wYaLfeagB?si=Mt8z5rFgTCupgrPtgPYCVw'),
          _item('Fun Playlist', 'https://open.spotify.com/playlist/07L2VWNAumBXxL1vIzQEEJ?si=HHhr-sXaSSSLevx587pOJg'),
          _item('Random Playlist', 'https://open.spotify.com/playlist/1Ybx1sS8RNVr4At1XPWjfy?si=qWgbOWx9QLaaXxu156cAqA'),
        ],
      ),
    );
  }

  Widget _item(String title, String url) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.play_arrow),
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          launchUrl(uri);
        }
      },
    );
  }
}
