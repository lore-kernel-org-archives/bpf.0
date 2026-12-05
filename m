Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475496;
	b=q0A4PTTGDDIQGhGtOWeT0xulyczQ6QLawYQ6GEVhUomUuRyOhsfCDzNgyyz8GXh56zly
	 xTra3rQKx+K3+dhVEDWpSZan8KWf5xuZdbl5DudKfcT48umV6BK4O0X9XE88tHSNYNFWY
	 f90EjcKPZeOYXk6XFdrk20PuS/Rz65k2drqF7qtvGx6XnoXfC3xkwCCJtHQj9UY1FKsjS
	 n+TZ0h35vqv67zPKOU5s/j7b6wZPaYj2921e+0O0Cz/27rPLQuDOyrz59SHL+VCI6rDSx
	 vdqoPJlCUmoSdTyL/MuUm4NxtCaC4IWb9FRa+ZAK6lKREQLb1kgKobQYc1hLPKDdwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475496;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+9yAkLZHNJFRsbgrt994rwguDR8YO1hiasL1G9uwjX8=;
	b=K0/hkeWBg6tcHiltTzx4YJidhkTVJHiHx9m/zoX7RLlels7M+hLexbnS1WRdVf5VzQj6
	 SwKQgVya/Yeou+QbPswl9JACgoK5Wcs8bkCnmukHx9+XpFUZoWuJpmmw+R4f2czJ+NelZ
	 QnQK602xJatjGUyItpNlQgNZZejofKWmwkxZmC68cGfVbpwrv03tWIduS54c6Ietazmy3
	 R8rHgs2S7EeJ0QAxQtWcwSNilZiC3oxdZu42ecWVrKB1GEI+ty+13ZmeyiLWxb/3/bPnr
	 i9pIpKuRGEk0uzr1T+N1/aVGaHnmDL2Q4J34yFY2EEhjw36nfTh+SMcTttu2b3N9PcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eY0GXEv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E373606A333;
	Sat,  5 Dec 2026 12:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eY0GXEv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490761F00A10;
	Sat,  5 Dec 2026 12:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475495;
	bh=+9yAkLZHNJFRsbgrt994rwguDR8YO1hiasL1G9uwjX8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=eY0GXEv898MqrCHASgfENeZb4F0atYv/f1CEE8Eo5WMtiTdo4/goyPqIhl/zCSpNW
	 MQijOkubcmxVvrm3Ww5YDd9jadXwuUd4ybh/g6r/6g+AWvrYPL8igCxHJ28FCpm0Ep
	 YJ/6Z0Wp8wP3rFfBfZZQL7gvv7Z6p0AJ+78u86xpB8uZLbzqdhNR1wfzKlulVZRcNg
	 KsYTXEhU8mDpLrLnQocyNvjl9bGKJdxCnX2efEllogtVECyV7Q0HDWpqupefYG70L0
	 LIqAU/v3wO6OaW8sUKcpQWLVeCotPILQ8gozuE7s/AHv4CdJ7BsiNnTQUkR8CrpNwS
	 K3o4r95a2e/lA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id CBCFA780043;
	Sat,  5 Dec 2026 07:58:14 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 07:58:14 -0500
X-ME-Sender: <xms:ZgoUaxDNzeAvgLHGwKg7tzdR4fFq7Qi4ISzC1uRJ6XdTEkcxJgyUkg>
    <xme:ZgoUa6WDK2R1TuExvUyBr_ZqSGVXNeY0blxfU27RduAjuai3pWpB25-jx9ruAeUYb
    9xwe_kMW98xrFdEacf7WBMUoOffPKVuT0-J23GqlBXcyLl9FPg4FVEk>
X-ME-Proxy-Cause: dmFkZTF9RVSk0KYCoQnjXRzd8r5XC77nWK6PmfeVUxOOyuEbuiQajqeTN6JlVoV+Vmut7/
    rJna/gBv++NZ+VYemjdmccWScQ7o1MF1WqP5EDXmaVj+lBmFjCfHnXjGjNBU8V+YbgBhHA
    XKJypmI4cxuuOmBaCSPfh3/3X84Go+2R9oEVT3n1HESjrtzzBnwLDj/llCQCnbFG7IKh5W
    KCIvRvFVmsrc9WWhJvNymKlcmhuuXbNYV+gvV7VhW3axUFHPBH/V2SPHrMZGjgoNrC5SKp
    fmPHGSkcYoxTeQFZruAnm0MT+oxkGythdh95eIzv2yGxgn2z5cIklD5rewbT7559Fg4sRN
    pdMLOKH0i7AontJyqLUbk3cIAQ5u5wsv1miZDbgGU9eANgbYL5+M3Yt3R3BpA2yjxcqH8o
    Yki7MilFOEvMkKSLsWiYZTkvdPOh+wYhb6akZZBeLIa288uarXPuVk+5tcWL5xZYPXZpvj
    wJyFiytWDPD47ycZ9AL4t2WLewYfPbZGvmlRMeV3wtO98SFSkZ40+XJqUqRc7NOLt9r3sR
    NSlWAdKSoRxr+IbR6OftO+WIui0sYf26rEnpXHwkukTouisGxl7ZGmKcjwYWVPlKjB5AiD
    eBSavUXcRBmhgh7RBVCnOOVcNsC+x4MRiL1NM979rYf5omWNKTKBSbEjuH3w
X-ME-Proxy: <xmx:ZgoUazb7qfL7oWxU6vSAqFNmxgBj-qTFqOkourFNA26PA2ckNMGT8Q>
    <xmx:ZgoUa2XBBEK0oKH6sXEQYtixJCo56hWKq1mLGpIe9J99NtkZq1uxYw>
    <xmx:ZgoUa-dVoIltYRU9Ztym0HEmqutxDmFCEees9yKIt_RiGm9cTz1buA>
    <xmx:ZgoUazMuQptYSTnAR284EVl_Fq8b4Ksu_7Bwgu_rEqpzgiNhkKsMog>
    <xmx:ZgoUa2LQezCQWUnzGsXjX-1PI9aAWzq60cQpOJavEwBGg8zISATEewt4>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8C0E0F60088; Sat,  5 Dec 2026 07:58:14 -0500 (EST)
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
X-ThreadId: ANXq3wdZWbNF
Date: Sat, 05 Dec 2026 07:57:27 -0500
From: "Chris Mason" <mason@kernel.org>
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, netdev@vger.kernel.org
Cc: eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, nhudson@akamai.com,
 linux-kernel@vger.kernel.org, mason@kernel.org
Message-Id: <20261205012513.15379-2-mason@kernel.org>
In-Reply-To: <20261205012513.15379-1-mason@kernel.org>
References: <20261205012513.15379-1-mason@kernel.org>
Subject: [PATCH bpf 1/2] bpf: Don't use an unset inner transport header
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A decap with bpf_skb_adjust_room() corrupts skb->transport_header if an
unset skb->inner_transport_header has wrapped around.

An unset inner transport header is in front of skb->data, so
bpf_skb_net_hdr_pop() resets it. But its offset wraps around if the skb is
copied to a buffer with less headroom:

    tcp4_gro_complete()             /* fraglist: inner_transport_header
                                       stays 0 */
    skb_pp_cow_data()               /* 64 bytes less headroom */
      skb_headers_offset_update()   /* inner_transport_header = 65472 */
    bpf_skb_net_shrink()
      bpf_skb_net_hdr_pop()         /* doesn't reset it */
      bpf_skb_clear_encap()         /* copies it to transport_header */
    qdisc_pkt_len_segs_init()       /* SKB_DROP_REASON_SKB_BAD_GSO */

The fix used here is to treat a wrapped offset as one in front of
skb->data.

Fixes: 33be492c2e23 ("bpf: Use the inner transport header after a decap")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
---
 net/core/filter.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2be65c0..892e20291283d 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3456,9 +3456,12 @@ static int bpf_skb_net_hdr_pop(struct sk_buff *skb, u32 off, u32 len)
 			/* It was in the removed bytes or before skb->data. */
 			skb_set_transport_header(skb, off);
 		}
-		/* Do not leave the inner transport header in front of @off. */
+		/*
+		 * Do not leave the inner transport header in front of @off. If
+		 * nobody has set it, its offset can have wrapped.
+		 */
 		if (skb->encapsulation &&
-		    skb_inner_transport_offset(skb) < (int)off)
+		    (s16)skb_inner_transport_offset(skb) < (int)off)
 			skb_set_inner_transport_header(skb, off);
 	}
 

