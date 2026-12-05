Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475543;
	b=wvWGbwAB5B72nsgtsFPdqFDU5ZL9v6GuVuUCgg+Iz52QID0GhnUoOOgKL9JndCpXDnr7
	 lyEf/hIcjAhsLhKfK32De8v8hOCikVQ49He9StDOj6VjauUu8qiqsdVah1fF9bUhxqzGu
	 qNeT/NjDK77pwmGDeV9Pojm17qA1tDKF8VxJUXFCSqMJkFY67mFxuKeB3rTlatezxFnfp
	 nXQww16kPQuxN+yNOWCy7LF8ngT4uRygLaiYEU69sQ3SRg472wrYs+CdhBNgP1DXxBJQS
	 /YWQMrBQkAsJ0uU7V0ZM7eSE93iVqFDSruHER4YmWv4bjl1/Idkqq+KU+CgvmtlaDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475543;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GDT4w87avzLie3+4EZiatu517BTNuK99qC0Cseio+wc=;
	b=brp2+ZabFMUorVWZmOKoUMgvWd+iy21b0twlJAUJck5fmLEAmPabgmRsA5FbDfMpoYdR
	 UkJIzNviIhoH4z+mTv8qXGbbD/hETt9hJ40aocNFiXxDgBx8WrbHGRomvnw3ph74yDjpz
	 RuhArybCYanAqeb/lg3RmzzD8PjiPYmnPpN5P+n85xJ5KvGxVLm/uxnrF5X3M2jIRHm2b
	 IF2UKvga6FbNpoGolb+tZw4QQwDbf5xLZt21jnFUlM/pbCcFe5Qw1g6njEw4dnRxXuFfT
	 d3vwqGEQVtHTXKO+phobAdoLC2qUAxWjEd9xO0GVa6QjS8jjEyfCen2LIYPNsv2kSvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNdGR+DB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33027606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 12:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNdGR+DB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9972E1F00A10;
	Sat,  5 Dec 2026 12:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475542;
	bh=GDT4w87avzLie3+4EZiatu517BTNuK99qC0Cseio+wc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KNdGR+DBKFBiRe4/V3uR6OO6K+uhTkeiE15ZWKoskErHleocVAR25ZnhbejKL/mdc
	 +a57xNQySIJvHUIo2aJVf8K81aVzQzbelcl+ih22icX70C+8TuylW71emkGZl8TVWO
	 ZmOVs9ENsGAwta80tAAPNBOmWOGKuuLdWTEgzlJMIplEotcn+qI5vC1IAtu7x0vvQH
	 cA8mbyXIC2fcg7XRHZsXX/txNW8kkhQ+UZDX93t7smrtOsAsqIfcJ/fh/qTZx2Vtnl
	 j7TexrwozAmwaeCzISh2msrU/FuKgKeQIl63ap4h3vJIT9vIUsrGoFdbEJYx3lcxG5
	 Y2PjxYDJyE0hw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 1FD13780043;
	Sat,  5 Dec 2026 07:59:02 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 07:59:02 -0500
X-ME-Sender: <xms:lQoUawTsWDPK6vBM7JlQd3rOmjQ3ngShIMMC7RoBhNkUrluiiAQ4vQ>
    <xme:lQoUa4npJqg_DNFfnre-0oy7O_ov21S0lPLNoSnx50GRhNRKQY0rB_HBQ1CkKZd0C
    pcAlWfukTusZixEyowggu8CbjKnyxby5g8A9xWS3bku9tupCO2ruupF>
X-ME-Proxy-Cause: dmFkZTFNbEYNDSys5Jqq3V5AAamP8bL6x0JgQMNfTGwCESuQl1BfSfiL+hZ4zCwDdch+T6
    7Ld5Qlb+Ea8ifn04mVMxrKxnQGSB7sS75I/s4Li3gsTrl96Hp4kiFpm0SmGW6/RcKCr63w
    cAvm9TEXZaBKO1uzIPq9DTOgbUcW7mausTDC5/a07HzpgKEeyIbNLZ0lv+fLv53H4A2Sum
    aFTEjt3+xL+bOZPLAmO8G4Gx/Uk+bemb1lKj2kWfEU7zJFWv8qLcM92FnYJ8xiTxxHh4Ai
    sPaiAPffACNAF/Ef2DiKHuNsLaR17rzUXUJnXh/9saijyMB/pLdO59m3LCpuEZXE0KY4jZ
    T2YPEWzLzETRFtiVjetZ8wZHJUfuYE5xyCh5qGBsxY6V0BNHC17geIIBqjZ3jP50Z1Ceqr
    YXz2sUGHUROPEBYcMKlDx4y46jO1oRl3vZwIhqLX53bx0qUmNSElwOdIgnrQcFiWrNhtI0
    Hmg0yvdoT0lpegQzzbr70mXVc4pYgqO2Hv4YL4Q1b+FHa2QTm1ymmWnEvTNhlrQGUt7GxR
    hFWzv6AQXs3JdVEGy9qjM71gK9BDX8y5Ecs0aFoIceO39ilFxLzmx6WonKCneoY6uweJcl
    R8D0dB7gujEy0VIbFpEvjs8et5uh6kqPiNrg83Sx9neBVFRMRSc+PcvrGwFQ
X-ME-Proxy: <xmx:lgoUa6rxGtjw-tvVwZFcGfzdqTj06mQOlZUi8SOwrnmDr4GtfpoBrw>
    <xmx:lgoUa8noeTs5jbg7WGL8Akp5Nf6EGTbi4JUjCOScdnLFtN6cofmjdA>
    <xmx:lgoUa3vzFQorGZJiwhC-iOMFo-mxHZ_BgdaZ2z0QQqD80pPzTKwAeQ>
    <xmx:lgoUazc-WZUdPdBMTMYrlbGfC-OaT_srM09r39ZSjv1yo5abk8_lHw>
    <xmx:lgoUaxY6YaB0mHDwUmH5Z3tnHN0VZb_zCZGWh0FEVr_t439JxwJaC-nG>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D2941F60088; Sat,  5 Dec 2026 07:59:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AXtvP6W0pl4R
Date: Sat, 05 Dec 2026 07:58:41 -0500
From: "Chris Mason" <mason@kernel.org>
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org
Cc: eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, nhudson@akamai.com,
 linux-kernel@vger.kernel.org, mason@kernel.org
Message-Id: <20261205012513.15379-3-mason@kernel.org>
In-Reply-To: <20261205012513.15379-1-mason@kernel.org>
References: <20261205012513.15379-1-mason@kernel.org>
Subject: [PATCH bpf 2/2] bpf: Keep skb->transport_header for ESP offload
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A decap with bpf_skb_adjust_room() corrupts a non-GSO packet if ESP still
has to encrypt it.

The transport header has to stay at the ESP header until esp_xmit() runs.
bpf_skb_net_shrink() checks for ESP on GSO packets, but not on others:

    sch_handle_egress()
      bpf_skb_net_shrink()        /* decap of IP | IP | ESP | UDP */
        bpf_skb_clear_encap()     /* transport_header: ESP -> UDP */
    validate_xmit_xfrm()
      esp_xmit()                  /* writes the SPI over the UDP header */

The fix used here is to check for a pending ESP offload on non-GSO
packets too.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 33be492c2e23 ("bpf: Use the inner transport header after a decap")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
---
 net/core/filter.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 892e20291283d..001837ff24eb6 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3880,9 +3880,15 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
 		shinfo->gso_type |= SKB_GSO_DODGY;
 		shinfo->gso_segs = 0;
 	} else {
-		/* For non-GSO packets, clear encapsulation if decap flags are set */
-		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
-			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK))
+		struct xfrm_offload *xo = xfrm_offload(skb);
+
+		/*
+		 * For non-GSO packets, clear encapsulation if decap flags are
+		 * set, unless ESP still has to encrypt the packet.
+		 */
+		if ((flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
+			      BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) &&
+		    (!xo || (xo->flags & CRYPTO_DONE)))
 			bpf_skb_clear_encap(skb, off);
 	}
 
