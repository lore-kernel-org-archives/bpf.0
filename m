Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364737;
	b=uEwYLnXOwL99GjehLDDLjMZ+s3mDwK7U2yjwoyFcW9MpkShdzYCIDWv9B+sz8T6DJYEo
	 dF9pe61BopV+s0lth5yERazFvNe+ViKFvFrN+wcQMzAIZJlgw/1+UW2lPxhP1ifp35Xeu
	 OY2iEIBxUPvN4scudAsqW0/+3gPiPSlVMzSg/z6V+zr/dI3adHT/SaLSGJuxfEI4CAPWY
	 louBxpkJBPrN5rshfWAX9JikD8/0DCxWDg7LHIIV5OAaUrzv/eml3qhcXxiCn2XJsAZJZ
	 kgAvlZrBgiScvWIRg0G9e/lULGZmN1LzesRAEQoRy3ayf8bD/L+i6Z2uproj4mwepqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+/YlR42i4Q4hmLqFoFK3Nst8oPnT9hzYVepwJxOaYOE=;
	b=KwPe3GIIGdHkaV86mg4Vu+8uhqhZJzYia1cyW/Eqjgxi80PaMsfDpqvNy6wclC4sYbCX
	 WiHMPuUjUIdvGH6eP9SSqYNKRmLp9oACcEleAkHGWexB9ISBejGyUiPnjvOkPCKLnqvwD
	 Egm5P90KiibVIi0IguXKPtQHOi21eKBc0cTUZpYO7Fa1gdTgHSCdp5ZharSWA0GHYmNgP
	 F8BZKE55IbYmLT4IB3wfxELSjjOv+FrpulXmoLeTMzZbtMkV5PH3RIa3RErUKpg8YfOOH
	 MfpllI31u8PX9rgnLq8fVPztGqFziGG//M3F+vy5b8Dq5RJK6EldD+j1quZ6NXNt/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFqgtUJx;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0671606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0671606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFqgtUJx
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so1410535c88.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 22:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364736; x=1796969536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/YlR42i4Q4hmLqFoFK3Nst8oPnT9hzYVepwJxOaYOE=;
        b=AFqgtUJx3raFJMLAYcvwfRN1cFauEoNy8CMSxTGffqdwuoVt0eJADZgcczjgIiP/9j
         zFokFBIT7Et3pYK1RvD0Wzby9ex3IpWkjwnd/Wf8poEzUbgwPi72DxTbECSIqjR6REZB
         p5vKaaunn+VpY5mnyu15Y2A9TwxJWSYxqjaJSdC2I4frv4GX/U9I8X8i4/uJyTiLi5hH
         ccmGaUiiElDcOiZ7VO8p++1P1eD8kEsMWv5I+7pSf1qNXe0dRwOc+WOAFVXGIlm4BTjU
         bkoUUq6+9SRHm6Eoop81tbUmGVE+cOI8Tba1UF5PfQGQMiWqrsbDw1ZFz9gcpAnWh+s/
         c1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364736; x=1796969536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/YlR42i4Q4hmLqFoFK3Nst8oPnT9hzYVepwJxOaYOE=;
        b=HFxVvq92VR+x80P99aw3syzCsuUBJO6s2+6ii5f90ITHkPs9qQ6JhJs6J6jOTiRv9/
         fNfEWj0l6SY7j30aWw5AtbxcQycRTKKBWbj4vrLZKPHkc6wr0lrrgKzJtGJo28LFlPSn
         mQdszjDCCPLFf5ysV22XgIdujes8cJXbiSJKc1zTI2QRZZHjx/dNB4t8M7yMn80ST4Up
         pL4yQ+TuHGWepYlkVoND45ub0oR0r9f1PejPPJcCS0upucRgNG9IrzyxGAOd1XAaUZm7
         1qsxIFrInW2GDqmwIyrN7I+Vltwe4ukRIZ4vLPmTjKRrdZi0w1Crjrx8OYWUv/rfqQGe
         cL3g==
X-Gm-Message-State: APuU4Z+W8XRIcPgmMQwMr8i96XRnFallR8dX31VxOrlgziKZeamlFsJf
	VseUmY2JMs9FFxyUgVg4G/fRtEJRd4ROCXzaG4xfYhU0ZkfDu/XFYPIKVdqk0g==
X-Gm-Gg: AZFdTZctR9AG1KfX76FJ6gXrL/WBGR/+eDSsZEVl76Py5RuC3xQLLYArbxExyK/PJCi
	MIQD6oKCDjgl9xjcgMAhy65ClYjIQ/osqoKcc8WpPs01CHy5htmp9FXyaVW2C5iiWeMsjLjiHT1
	gfErNFBFPTS/ve/JsGAdRJMpzwOIqe79PU8orZSVS95r5qAW3xreHf4fXTShcBqX7AuNFtZudw4
	OfCImxMitswxaBmeMYVLOIceYFbCwjLIWHKStKgY985juJtvMkAAyCpKOTAGEiCkuA+2UCb0QxG
	AItEb3YOx73uVBvv+UYB92AnH1ckOHv/0JjZteJp+rMgSK9wlfOUCrI4AQjModtVoLSX7LeWzye
	a1eChofo9VqyTOAs441qEAXDOn4hZIltsfJxd5WktFXoqIZcE/ll7LcBAj0HfrjNE2Wc/dP9Sx0
	GFc4qgjL67yeGWbXHQ5BX3CaQp0YDRP+OYK/jda5Z7UdFKTm2K4TcwxsNs+455YpkSVxFpBZ2oY
	lNZNnf7K4T92x1NeAmqyzMDOSeeawh45xsdbbk60o1HrgCQ/lRTDLdlDcUXDLUCO7I/IXcK8kib
	FLkITSCg1kx/OvzKtu8uo7BwMivsLRZpsxzeNn24hV8NluEnYDAymx+BSx1yhOSK
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5d70f9515mr1158991c88.20.1796364735815;
        Thu, 03 Dec 2026 22:12:15 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm4721668c88.0.2026.12.03.22.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:15 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	sd@queasysnail.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	willemb@google.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf v2 2/2] selftests/bpf: Expect TCP_ULP to fail on a socket in a sockmap
Date: Fri,  4 Dec 2026 06:11:02 +0000
Message-ID: <20261204061110.1929596-3-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
References: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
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

setsockopt(TCP_ULP) now fails on a socket in a sockmap. Check that
instead of setsockopt(TLS_TX).

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 .../selftests/bpf/prog_tests/sockmap_ktls.c        | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c b/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c
index 34737e8df6ea..749b41b743df 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c
@@ -118,12 +118,6 @@ static void test_sockmap_ktls_update_fails_when_sock_has_ulp(int family, int map
 
 static void test_sockmap_ktls_enable_fails_when_in_sockmap(int family, int map)
 {
-	struct tls12_crypto_info_aes_gcm_128 crypto = {
-		.info = {
-			.version     = TLS_1_2_VERSION,
-			.cipher_type = TLS_CIPHER_AES_GCM_128,
-		},
-	};
 	struct sockaddr_storage addr = {};
 	socklen_t len = sizeof(addr);
 	struct sockaddr_in6 *v6;
@@ -165,14 +159,8 @@ static void test_sockmap_ktls_enable_fails_when_in_sockmap(int family, int map)
 	if (!ASSERT_OK(err, "sockmap update elem"))
 		goto close;
 
-	/* Installing the TLS ULP is allowed, it does not touch the datapath. */
 	err = setsockopt(s, IPPROTO_TCP, TCP_ULP, "tls", strlen("tls"));
-	if (!ASSERT_OK(err, "setsockopt(TCP_ULP)"))
-		goto close;
-
-	/* Enabling the TLS crypto datapath must be rejected. */
-	err = setsockopt(s, SOL_TLS, TLS_TX, &crypto, sizeof(crypto));
-	ASSERT_ERR(err, "setsockopt(TLS_TX)");
+	ASSERT_ERR(err, "setsockopt(TCP_ULP)");
 
 close:
 	close(s);
-- 
2.56.1

