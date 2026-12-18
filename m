Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619544;
	b=DvvGilse/JbEvjj2ugZcsEnV7AkwyfzSfCalKFT6wS6wY8wUeEDmWsewi8NfHWcBPnus
	 jB67kyVVUk3mxhSWs8wCKcwJmolulwCRH4yT9YenfvIICU3BZrzzBRRAEIds7vaSL9HJs
	 kwGCtDyGM8gwtrzu2jOSvVqQS1q0PTHfQf7Wf8nyoQ0DO2978AamAaiCKhDNTUaJELV2M
	 W2M6tFI32/XQ2zT0wppyMNkqS1vIXwniXUBRCwDydrkFWkXtHBQvWpO3VrzXqWNUxf2YI
	 3ZNMwghRNa1vlGUCeBBNeS92Kcx2J4F+MrWmsmYri1a+2FRTzdkF8Wus35ZPr+JUMww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
	b=J2ZCJIdF5upobd79g9/CgZ6ZPgFLht8EEWROfnz6taYf1DjMn4aY6cbMoPfFJw4Ruhf7
	 a5c4/pCN6PTEtaPmIXGbluu07wD+4ioTQ+M9mnSxh/ba1izWUAi6cNpcMwgiFctzjFSol
	 EtdbAoJSnSfT6eJzjRIHXjY693NgtfNC+2/2nFgvVRHQt3x5i2+f/QnSImKtn5Q9HuLAa
	 XLIVo9OVDFZGtHltPLlv+GGK3MKvGpAolMp67wxwlYig/VrZsuTNs9YySGW9pwMebgcvL
	 eqd9ZcCF91/suHTaAXJ7flbNrtkCBqwtDVmyjph6PxrBSvBiENebkZuoNEi7mi4JkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hhe4rCs6;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FEB606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 18:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1FEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hhe4rCs6
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566cf8359cso362988566b.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619542; x=1798224342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
        b=hhe4rCs6RjnUkwrqi98FqxVo1Yi3+K7islrQtj6xGjSWh4qKndI5JYsMcSQ/Cj5vaj
         174SIqHSlApePRuhjcOmyHMRGFwoRKeRHAcMUWQ3EGmEVrRGSjLci+Vktxib8UZKF9Zn
         7iyXz7tZ6fCzXbegKXnW0YZenqHXzDb2cbWmv5toARj3YCtwK/XNfGVxKdNlaSdz66Oz
         mUnQ6yXt+2ecnMbOSAPmg++fa2O0Li9WP9K0Y5PaM9SBivw6JUwRYOGmdsZC7p7kCR7Y
         hV/B/tuLhN5sX7YnvMBCgkYs5BLu3aILCB97tH3jQBUzS6hvU7NkzbnCOmcL1RdHBQFh
         gGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619542; x=1798224342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWLOgZC2uZ4Xbvk4lKOnsZluWpDTVAk6X/sKCVBjb50=;
        b=VEhpnUzuh8RgJBPkb0TDc+N74Lzd8Pq1B44OI0udx2AsbjShQA3uzP1UMIGmnTZ8PI
         0hrsqqcpcRHes7rOncVrI3632l7w6eVddrnevmFtmpoypKNQMwA5DRFcgKPt4IS/2rVh
         cki0+a/oAktQpM18c2Y6Sgch4/9LHkdZhXZvxkL+GcKb9BYVVfIBJSGBY/tc9FRwG47t
         iqRYtiVR2Cgr0WyGkY+mpc7YTnAdsWLMH1KfeScZ2IbdIbe4IFstN60ITcM3tOkFxPH1
         T/35VZzOhgT7uowSB0jcNZeVZkcX2q/EwTBHy4tCqjo13Zi6wM9OiLwVgGZw2w5D+oxG
         mHlg==
X-Gm-Message-State: AB4q+uGm+sEa7xk4jUYSzhhjKYJbX09JmaQk5lMAHrDHgX2uq38k3uE4
	sPU0QZJeRvlh3JCQv3X2N9B+hw/GRboYtx+ExKxMnPUYHaaQWqmnaSU6fA4du2pN2T2ZyjNF4ZA
	JdqJi16GR
X-Gm-Gg: AZFdTZd+HCQ3PJm22i+LQFQDSIoRos8uAzpFMGsoWsYUv+j9UbX/eoT2Zm7dRV5c1Xg
	Bh3qDIeweJnY4E93iFDvtTnTCVJGo15mH7GgEWAlXCfzayR8xm3zwBof+tPOVlPnj84i0BeRQzl
	QeXym0I5z79qBDbqFRuTkNs0pqmbhvkf9YdoZVRyIBWjHspfNd603zqCiSwfD+2g/r5uyHg/3X1
	LGJNz/SAqEg6Ij7JuOcs5H08nMS4WtPNZqavtepiIA4co60MnnJv8zQaZpBYse1cQ+pFR1z5MBC
	b611BypD3HDttH4Eb3cjMbi8mT+1NiUmm3xJc5+251EiCfvi+MNtOwCKkfZrPjukEf0tZ+BTKwE
	NmMW1lxYCnXUOnKoliMe66gvseNHMiB466JDwAxuZ7EAnudTCHeDjydYLLsu0EzFzSAPhwZteQx
	zpcYibX7q/kODzcnMlwpB+GmAHH9mdjCXPhYjWfNIAQM9SuQitW/FV+R0YI5116Xh+aEn6lQEne
	85ihLBXC9NqidsZ8oSFy4NZ/WM/HPZw1JCDOAKl6UwMai4mqbpbY7U9JX2tQiQikkL9DBIcDR90
	BXwp2EdC6lZ/Sjwbrq0iyKoe/JWjqfsEBny/RL70akHR5RQDjK+lV3ROe+VByD90hc9gP/KVe3L
	3kUcQaEaz5tjPuJpnLzKv1RgqTopLvm5OkB8qy5yHGNVbkXlSkQEF33HSRwX/6s78lZpazCg+Ze
	W4VMEBws8FxisO9uwF5O+CT6YXcPTAaG/FrLoF+GVraxgUPee7X1OjqB0bCJQhHgSLw7bN2lKqE
	C2D6atGd+TXXO9Jv2KjeuKSg7ZavpSRnGZM43NFvYMZyyq3TIz82w2p3OWRpqMwNcK9MnAlH8LC
	9j1pwxRewPDwIXMm8oSe/YZQYB705xgay60=
X-Received: by 2002:a17:907:b420:b0:c56:b3da:c0d1 with SMTP id a640c23a62f3a-c56bfc06112mr272044366b.19.1797619541928;
        Fri, 18 Dec 2026 10:45:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 2/3] bpf: lwt: keep the inner transport header of an encapsulated packet
Date: Fri, 18 Dec 2026 19:45:30 +0100
Message-ID: <20261218184532.1340667-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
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

bpf_lwt_push_ip_encap() resets the inner headers to the current ones for
every packet. A forwarded IPIP or SIT packet that is GSO already has its
inner transport header on its innermost TCP header. The reset moves it
to the transport header ip_rcv_core() set, the header after the outer
IPv4 header, which is the middle IP header. qdisc_pkt_len_segs_init()
then takes the data offset of a TCP header from the source address of
that IPv4 header: below 80.0.0.0, in 10.0.0.0/8 for example, it is
below 5 and every such GSO packet is dropped as
SKB_DROP_REASON_SKB_BAD_GSO; other addresses give the packet a wrong
length. The reset is there since commit ca78801a81e0 ("bpf: handle GSO
in bpf_lwt_push_encap").

Keep the inner transport header of a packet that is encapsulated
already. Its inner network and mac headers still move to the header the
program pushes the encapsulation in front of: GRE and UDP tunnel GSO
find the next level there, and IPIP GSO segments the middle header as a
packet of its own.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/core/lwt_bpf.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 34eb62da18e29..7cbb701c8c90c 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -685,11 +685,18 @@ int bpf_lwt_push_ip_encap(struct sk_buff *skb, void *hdr, u32 len, bool ingress)
 	if (unlikely(err))
 		return err;
 
-	/* push the encap headers and fix pointers */
-	skb_reset_inner_headers(skb);
+	/* push the encap headers and fix pointers; a packet that is
+	 * encapsulated already keeps the transport header of its innermost
+	 * packet as inner transport header
+	 */
+	if (skb->encapsulation) {
+		skb_set_inner_network_header(skb, skb_network_offset(skb));
+	} else {
+		skb_reset_inner_headers(skb);
+		skb->encapsulation = 1;
+	}
 	skb_reset_inner_mac_header(skb);  /* mac header is not yet set */
 	skb_set_inner_protocol(skb, skb->protocol);
-	skb->encapsulation = 1;
 	skb_push(skb, len);
 	if (ingress)
 		skb_postpush_rcsum(skb, iph, len);
-- 
2.53.0

