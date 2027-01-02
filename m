Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853018;
	b=SrgDe61PVXSOjFf5P/8epeOLg1wnk3vp9RDlmkouAoR9vTdksX2fJlQh0ssiPs0EHXKS
	 UQoTwmHLasNgrs0lldFpvIBatjvO76FeS6Z8ZQX86noZ7URzoQ5vhwwhitZEpS0p/2gek
	 VY4rV2Ic/aOuslb3LXkLzV8OXKW1YLLJ/F1sqRBpgIB3e9dBVr0MMfjXfD/HDl4bDXJLH
	 DWOC5vUE3ysTjQ36VoirhiRA210ZWZBa33ea4SL/IsPOHcKMXUyCzBt2NPkiOCTDxvex9
	 ZpNzkmAV9Dt821DR3yETweJHpdB2vPeA1FiRNyA5kbiY2svQa+PMBPFX62NkslwAnfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853018;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u8UTGjaCgYI/PwWlsL32jvxRTpOpW5y8Hdg3nBgoB6o=;
	b=1Xq1XiUooAWzvDqGWXSamXh3CbfQEtumZA82JOjRNlYdlX3TYoE0hszH3D/P3bZX5SZx
	 mX4AvCoHkIAe0W5Gt6W8M6N5bcKFgiYl+F7p2rvaBhFPA9hJ6QwNn6o63rvfK+EUbWIJY
	 52d93vJRLUGpptWfCcs6hfSI9NnPNNknLyW4uyu6g6I0eFyjIAt3HNU4qLd4L8fZqn0EO
	 JvFl2TmW2oHBFq2/m9KliFKoNRq7G09uVvTQSdzwxLwd8sO3+ec0nFJ9jgg9jS9JsxpGS
	 0azyzLq9nfDvn4aQ2UZgK9geTHwn+/7Lj5+0dZZ6jw3+BdCejsuU0XnYYlgnbztK7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="Soc/4BJO";
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A6A5606A690;
	Sat,  2 Jan 2027 01:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6A5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Soc/4BJO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Soc/4BJOOrjWMj9c8yUKS2pMu24oX4goFrWIAJlCm8uP/MyLYNKibNKDmWHMvQVGrxhAKyyl6klm5
	 S5F5EFoyYCaPov696+AdsEc8xHoviv8oSoC9Pazu0xW31loXKGmrxeWqjl+jZ5b4LDF2E0HkXqzxNs
	 qA6H6DMms/lC3EKg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b3851983af-a36fb;
	Sat, 02 Jan 2027 09:23:36 +0800 (CST)
X-RM-TRANSID:2ee96b3851983af-a36fb
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b38518ce4d-ff5de;
	Sat, 02 Jan 2027 09:23:35 +0800 (CST)
X-RM-TRANSID:2ee66b38518ce4d-ff5de
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	William Tu <u9012063@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Thomas Graf <tgraf@suug.ch>,
	Pravin B Shelar <pshelar@ovn.org>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 3/4] gre: accept checksums in collect_md mode
Date: Fri,  1 Jan 2027 17:23:23 -0800
Message-ID: <20270102012324.87438-4-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
References: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A collect_md device has no flags of its own, so ip_tunnel_rcv() and
__ip6_tnl_rcv() drop every GRE packet with a checksum as a mismatch.

gre_parse_header() has already verified the checksum, and the metadata
reports the flag. Skip the check in this mode.

Found by code review. In a VM, TCP between two external devices with
checksums doesn't connect before and works after.

Fixes: 2e15ea390e6f ("ip_gre: Add support to collect tunnel metadata.")
Fixes: 6712abc168eb ("ip6_gre: add ip6 gre and gretap collect_md mode")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 net/ipv4/ip_tunnel.c  | 4 +++-
 net/ipv6/ip6_tunnel.c | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
index 4f0aafac6a80..87eec91c5ff0 100644
--- a/net/ipv4/ip_tunnel.c
+++ b/net/ipv4/ip_tunnel.c
@@ -395,7 +395,9 @@ int ip_tunnel_rcv(struct ip_tunnel *tunnel, struct sk_buff *skb,
 	}
 #endif
 
-	if (test_bit(IP_TUNNEL_CSUM_BIT, tunnel->parms.i_flags) !=
+	/* a collect_md tunnel reports the flag in the metadata */
+	if (!tunnel->collect_md &&
+	    test_bit(IP_TUNNEL_CSUM_BIT, tunnel->parms.i_flags) !=
 	    test_bit(IP_TUNNEL_CSUM_BIT, tpi->flags)) {
 		DEV_STATS_INC(tunnel->dev, rx_crc_errors);
 		DEV_STATS_INC(tunnel->dev, rx_errors);
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index d743904425f8..fcc00d75617b 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -817,7 +817,9 @@ static int __ip6_tnl_rcv(struct ip6_tnl *tunnel, struct sk_buff *skb,
 	const struct ipv6hdr *ipv6h;
 	int nh, err;
 
-	if (test_bit(IP_TUNNEL_CSUM_BIT, tunnel->parms.i_flags) !=
+	/* a collect_md tunnel reports the flag in the metadata */
+	if (!tunnel->parms.collect_md &&
+	    test_bit(IP_TUNNEL_CSUM_BIT, tunnel->parms.i_flags) !=
 	    test_bit(IP_TUNNEL_CSUM_BIT, tpi->flags)) {
 		DEV_STATS_INC(tunnel->dev, rx_crc_errors);
 		DEV_STATS_INC(tunnel->dev, rx_errors);
-- 
2.43.0



