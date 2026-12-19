Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711428;
	b=oX1qKpyitBn5jnAM9VA+SEOJVOXJqKuqSGsxxaw2Vq8Pis8QrHHIA7MzXau0v00Yns6g
	 nO//r+x1UE+10TFW2EMVl/ptmtoiIPN6yu8uPUc4gxr8xzcI6Wkm+T828N3o4jUNNdohH
	 VlZ6Z9lpqihUeC+2ILe9lr5s+VeH4sT84Xcj0xesTIiR1WkjY7oEFvWbuqfRdfBDrEmPy
	 Dxl7RvmdYW34VUsQxt6ZOvnkHIp2uPbeMQgICreqj/87xagqqtJKAw20ZzuwPWv/cc+hw
	 nPn33JP6F9sw0UjyYzWepoTD0ZEaPwiBgx6F8hHGCaK/iKhaAMpRx/UNIPEKNNllE6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
	b=f+CgbLpcc/p1Ysf0cpA0wAO3hIvY5F7NPpte1BywTbaLWMBbeRjoFUhWI8UIyO5ZlHdZ
	 DJNoAqp1HMhwHunxJcynrXzkLXFFo/nv+llSMSsy6nJBoTzNV/RHfGKrHAMIcD1MNC7gZ
	 LJvgJJTGtdrFeU6HgKWr6cklcqPw5rZy1V0CEExcBml7vPgT5rwSfUdxmm3KiQ4ie41ED
	 IiG0i21sVMnj2Hs/pT5XibfsWQUOYSFn7y9TqJsezMiiHD3ehRrLLEOiRXjBtwTsFgphp
	 o6+Ntpkvq0M26/OWNVaO8W9Ym1e+fZyRSa1cSEIJM6INIUQmn5iIpnch/Zlzb3ZRoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tn61qEyr;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7991606A33B
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 20:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7991606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tn61qEyr
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c646b924so221301766b.3
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711426; x=1798316226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=tn61qEyrtlCPJzKB6iSO8LmXQZHhTXn0PZCxv2oa/GvqD0cUHRSqKvQ1mjtXqADqV8
         OTtuNAuq8VqtAi1zLsBwkdQCiSqmHxJNem8ef11TBRLmvMO+c8gRIC/CkRTzNJ/dMDe+
         IReXBlrO6mnlVo4cxeVTwICnFa88aD3DoxQFiXDRtcHTyRjB7ZPfBJBog3IkoiN9POVE
         bVfp3OaNdkQU6+wzVRI/mT3ej2VTe0MKANFQlLDvnsBGTjaAcr3Q6xL8tDZv5hUgdQ1U
         012ivUj9KZcB7XkM8s8i56Ks4LBOKj2e8Qe4mnoACKLrZhRexCGkLxkOESjkgSwS/tTv
         p9dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711426; x=1798316226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=J1KsxY9Tk887x+GJ0hoWq19gv/5UBxejcZVN20I7thFJHBwiH12Jt2SfKNG7gsw21f
         Yvx9WjtChAz9XWKCEAOQbmk/wXvEJR1JUisHlFjdV+U9l/aW+EiFHPXWGJDO/EMEaf72
         NQ6hMV9qYOCPh85Kmsn2g503pI/H6nxQ1Seo5E8Z2aw6ZxM5SPt1p+ZK8HJ5zIZJJ5el
         cTenrhGlBXpzvAavYL1hy9f19autZcP1w+hvnhRCbWXqm4R+57oyhtKn8FP6EF6XWut0
         O7na/EUx8IEHd6y64aM2lWcVTrZhyWNV/nNdP1uWuZiYhdyYwj3lJCY4a+aGgxwCCmZo
         2zjA==
X-Forwarded-Encrypted: i=1; AL+hErE+zCGUYJChQlncVzYCg+t1Oon/J0nna8PiMskrHdaTB4iyNst9IMvgh6glMPvnYUXsm18=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuoOR7JnKW2f9fS0b8TnMBb8Z5uYugTLKDqepRZCQ3Wi8f4btu
	vj3tOJVD9WDDE+gSTl6WjplgR8PmK+1uBNikNoxZX/ZtlRxvTU9ixGs8PWAC1BpKBw==
X-Gm-Gg: AZFdTZf5UGb7uruVH34iG3Y30hChQ8wWMIgNVIvhGpSG7cUwR5apjGrMWlNcwLIVJWG
	9OfntiamC9lQujbAIlm7riB/5w/t/KgwP8y8diCM79X1O1uS+zY3ymJy6lIfJlscNKkQMiySlrM
	KtEDGG7baNRynwWo+ql/rgY3Eec5GKJkpJT96LKCvW/kwp15tDnDsIb8U99KS2ZIjEwusl+bGuf
	mz9M4wqLeajihx0DIVkOePEVw2WZSWUDCK77leyj47/SBoQlfUJ29TYAVQpYlYd0ky9Doi9+JoM
	1BbZAsuMtL02ZcOmCHktsWv9UbwDq+5PR9vd7PH6KVwCm6ZjcyleXjRJhqmihwB3Miif1RN+fjh
	iTe5XJllchSnvNaeBaKCS3BGjZE04V0tPD49O4mF4SKx12aV6wM+/ufLjXDoywQHNn6S9r5+P3g
	jSK7GDJHjc9BtsutjpdgV0atX0RtqXA7/w65MdSVyoT7A702KdCmC665oMbKivWDq8VoL9Qs5o4
	TZ564WuV156jsvLFZ+2aVK5LREcsC66lxyXkfzN5chz/TD5MUMN/MmNAKOkGS8YzQ7anXRzUkbG
	TIU++Qzc9cvLWNU8ErA7OC+s1urvQ0FZLvp6Sd1KMojc1N+zNzNwqTBn8IxQmiGfkkdJCZCOj9J
	2//OmMseyI2fGC0OsslD8iGEOZBFS3/BwLA2S4XCcwJFDJYZlpBcf+kaLOY0oHXTKJ/1i27dWKn
	EmncgIYGQEgvrjPafy7jdDl7x3cMK7TvwobGTvTIbzHBvWDSYxl1JMAP1dIc0fJ5nfH2r08yxQV
	g4jyhpCX8WAp7Kj+P9hRygQmofTmMHmNORCwZpLM9ImjWsLnRgQyhG0n1sQ0KIbAIU0UxJJEl88
	VAfzd0aI2kjA5lsIytDodaR98Ury4loGC1E=
X-Received: by 2002:a17:907:9688:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c599c6df0damr125407766b.31.1797711425068;
        Sat, 19 Dec 2026 12:17:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 2/3] hv_netvsc: keep the RSS key across an attach with one channel
Date: Sat, 19 Dec 2026 21:17:00 +0100
Message-ID: <20261219201701.1672758-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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

Since commit 17d912568984 ("hv_netvsc: Fix hash key value reset after
other ops"), netvsc_attach() programs the RSS key that
netvsc_devinfo_get() copied from the old rndis_device. Every attach
allocates a new rndis_device with a zeroed key, and the key is written
only when RSS is set up, which an attach with one channel never does.

So after "ethtool -L eth0 combined 1", "ethtool -L eth0 combined 4"
gives the host an all-zero Toeplitz key: every flow hashes to the same
value, and all receive traffic lands on one queue.

Start every rndis_device with the key of the device info it is created
from, and give the device info made at probe netvsc_hash_key.

Fixes: 17d912568984 ("hv_netvsc: Fix hash key value reset after other ops")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: new patch (Sashiko on v2 2/2)

 drivers/net/hyperv/hyperv_net.h   | 1 +
 drivers/net/hyperv/netvsc_drv.c   | 2 ++
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index c6033c4a8fb64..9edff5e054dbe 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -170,6 +170,7 @@ struct hv_netvsc_packet {
 };
 
 #define NETVSC_HASH_KEYLEN 40
+extern const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN];
 
 struct netvsc_device_info {
 	unsigned char mac_adr[ETH_ALEN];
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 2a218ef856710..ab9f13d7b6211 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -960,6 +960,8 @@ struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 		dev_info->send_section_size = NETVSC_SEND_SECTION_SIZE;
 		dev_info->recv_sections = NETVSC_DEFAULT_RX;
 		dev_info->recv_section_size = NETVSC_RECV_SECTION_SIZE;
+
+		memcpy(dev_info->rss_key, netvsc_hash_key, NETVSC_HASH_KEYLEN);
 	}
 
 	return dev_info;
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index dc0ec780b068c..bb0fde6487f85 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -52,7 +52,7 @@ struct rndis_request {
 	u8 request_ext[RNDIS_EXT_LEN];
 };
 
-static const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
+const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
 	0x6d, 0x5a, 0x56, 0xda, 0x25, 0x5b, 0x0e, 0xc2,
 	0x41, 0x67, 0x25, 0x3d, 0x43, 0xa3, 0x8f, 0xb0,
 	0xd0, 0xca, 0x2b, 0xcb, 0xae, 0x7b, 0x30, 0xb4,
@@ -1492,6 +1492,8 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	if (!rndis_device)
 		return ERR_PTR(-ENODEV);
 
+	memcpy(rndis_device->rss_key, device_info->rss_key, NETVSC_HASH_KEYLEN);
+
 	/* Let the inner driver handle this first to create the netvsc channel
 	 * NOTE! Once the channel is created, we may get a receive callback
 	 * (RndisFilterOnReceive()) before this call is completed
-- 
2.53.0

