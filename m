Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576268;
	b=KNUSaJ4gq6efe4Zdg+O9GEi7OuEo/IPemWW4H9jeY+GihZbB1sA1W6bz/joLKkfalB5V
	 6DrTqh2Gt4DK8vvsE+RQ+ol2kLgABZ7ZXYE8mt8of+rLj5Wy2f7WFpcMJf1iLLcOJyV61
	 4RadfihBGVpzyRl3P0pIe18bG98O3kz0vXIunfP3lqhvGD/JA4dHAJ5K09Qvf336bD7aa
	 CLcL62vE115ZHLxCUo9H+qwGcnhpZ7z8INimE+oG6nLkX9hdsy0VjqJ5SLIt9C0PIqCUW
	 5PHdy8XPA0SSZfsBPsMDrVuJYgD/8WoQVK4+LcdoAqfjokkxxBICbNdnyyBW0x/YjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=46KqfavZ7zu1uCZG40RTFeAtTBCEV9OQTkqWXbTDSlrZKQk7qp1tXupBu80CImKMaXcL
	 y6Z08noC7KmOSOMVxJftkjVZJzPG0Ls2Qs/ABygf/4KeTdQDBMsoUx3in13B8NRM1l5xz
	 Ir6Ey8YLDOZrCtfnlSx5YyuvGCAw66WfkaQbTCLITmYHHs9j2/IZIVf74u5+P4zXdbDhl
	 4kGN4yhLOoluUo8UJqB+wdBjLLGMS8xK8dn7nIMdD+jVC6n0H0GnAU4evMi8uTitLXa4D
	 pbCquytkHH7tjWWyAPpv86L3mUgTAiuhDrGNwsqfRzc+GDUWgsbj+F/JNZMEKOegx/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5B7606A696
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5B7606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso2755371a12.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=nprgaNCvait1/NaxKiurzskYiXvXqON2qF2I9UNHUyP524mgtHZKWNeDt04wO9FbDV
         tkDR3dTa87d8zQD2YTiQRezJgTIyq1Er434dkEO9ZvM9LgvwA/2eZMH7urqBpNunBIEj
         gS91aQnjDcSYNyHr8yPEz31ONCebxqfzuTrivjblYW9dojB3zTlHcSRMCSwZvk75w5IX
         sdEmtHB5n2gTMXb5fPtM97n4QU+XkPxlAebowlcpSOeMYu7DEpkLilhhRc/Y5SJLhUef
         rxdu9+psW92AWkNII+kXgHELJqScrdIRz1nVzOz7Ov0o6/yD4xYeiSTvuC2jOYh0Be+9
         D1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=0/luXC/Hj9IwGEck7nztyGdV7oNKFJEKMZCErZmHBTbDp7Khj3Aky+jdO7jxvTn6Xe
         u6uesm0iXIVBQ62iLDlKp5bIGC2E7aBG4VGQ+oDsfEUmQ2EMAJhvo2fUV1FvnIDRGTvO
         D7B0XXw8enovH9KJWkb2y9RricKqXAyPmZsEAlPPUUqIk/JDszh1u5GkK/2AoUKqq2AB
         +uEY37GWzrea5a+xytHSUv4aQzqBIaysY0H39V85vPUQS4mFq4aVX7tG1E6i86I3/rjO
         sAEmnM09cRp53oYaOAJsZ3esa37+3KeqO4fRDrNfO5Y647ajtlYXKLypFLkMBrkmwBEg
         Xtyw==
X-Forwarded-Encrypted: i=1; AL+hErEvYgW+6kMdpvpgqvUt+cBu0fz0Z6yxTg75SUEwkSgy9SjvZ3V7dh/FP4sM5EhtRxR61us=@vger.kernel.org
X-Gm-Message-State: AB4q+uExu+A4dEb454Dw5vcynX9ynIbQGb9kj9Gy/zLeR0Xl1aWMp8Ic
	77OZVZTfk3OcNv12D+VpQp9L3Ro3hAioTmTr5IiVgfRYOkRG4UDhM6JZHeEBYSk+Ww==
X-Gm-Gg: AZFdTZfcKeb/l7gEvM9cmkdGl84VDdumfZycZbTnFdD+JouSkNLIVI/Y98MyHrtcg/3
	sguvpY9Act8WSNdkZPKv/EvDEUzzzyC6n3HbQrwNhkWxu2KNKvTGS3QpLDVbQPtwzTBZtvoxr4B
	dXn21adPSzzfb6wTCTVxzux4PTGhYf78YrZsIbiQ4u1VaWwdEV7Dnh7xYI5X3OdsVLLIpdRp7cj
	4qwzXr/wavqewFTfU7lDC0QxBMReKqSHHk1+KzGgs6mQLcrlXcZWhYSGMAwzJnT6lROazNvv0XG
	nKtcUvTURdHp/v6uIHG1tpOqsfFCZuUf9ysp3MzoHBQFIkNVXtBEhbIiVjy53vNNYl9jnC+qiAM
	e492u8B05UHxM3BaQaKS5pcBQ7WOyGI9pZgm61qKYiUWLGIKnHO5754uGb5GUMdPjQrCLoDL+hv
	EU5X8xzdK5HiLXQJEc4T6vKUfZY4pu+dx2gglXWNW8XvKGIkv5bru3F+PKoG8IZ47Hj5Zl0bIrk
	WZczMZY6J5+HbBvuH+RvMyabC4t8YKmVWuZN+Lrp7HlzdSk0+U5GyXY0m17TPwXdicUAcSPK0qc
	WDPtM/iHRWPcweHNQEkWx1Bf6BA4mh1zDd7G5jMNMJHnMxEHdhH9VSNf62lXJ3HZWSWst3twnfq
	zorHO5dJnRY8M8sXp5lUeUIXXx6/mY2/ZYilb5hX1HuGZL8xRawWUV1mkdxaBnuFaAUxc41HYqD
	mKvIGhBrM97AdEm30MZpVXBS5nyCOse18xOoobvwzZ2S1IvE/aNA/fAzieERy1LDqrrT6owYncQ
	jZTxA17b17IRM4/uMOnr0dDTmfl3dULs/j2wi7JqcIyoCzfotvknLFXDzxS7anoCMN6zJvfrZBJ
	ZxoDLyKiFvV+Jh73YFrtYiyLoKPcv4IO4d/5MZprWmc=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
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
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

