Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348120;
	b=Tti42hCovRqOchT+0WrcSfuuw3hZ0nvKRthAVls3rbjzbIqitMaIka9fWe/e+csk9jYd
	 pH/DFMHQxdFjqzSqpW1tj9z9TWmW6RzRahcubIePvZwSbpF7c7h/59rFCyGmN9N8Sf8mB
	 y8YxF0pyzSjj+Yy6FknG9+RzUV/AvM4lFn2dWzJQ5Ta0cOtNGNx0ZkXPgv1enCCt7DI3p
	 6lKdb0pEUPRgG8LALLKQ3QEfH4DsweFocWCohvEnWZASQIeYpJmh3hBp57Eu9Ecnx7o9W
	 UCqpsvC9SDEb3iSLh4hjcW7PuKZthMhCj6D3RUoOvslqgJi3XOcS+n/2+XWCi6eOprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=I9Xt8kNogv83oPZ9n8rUbhY5STGzzYVcNbRTQlskmX4=;
	b=NZx+DlTh1xnaB0EayePtsCtss1mh8lWFBfHvjv7HomnFONgrOToteUrZrm75BArCcqP6
	 S0ibkyfPtIo57ee23mdeag200IWi0B8ib6GE4JYpRP/eO5mwDxaGZIA+E9qIQvG3e+IBW
	 fxxl3AbaKuYDLC/2Xnrp/fHyXNVxEr+FfFYBF6aIKcyl6zXg1unTLOXajeltXzJpc3UnO
	 5ltdrinERrpYLLtAkImQqILTpSpKGJT+39FiROq3q/diIBt641pPV2IrgJHP1BFO6h9K7
	 Qem3A4eyT5/5FowY3FqpStdyyBXFj9XWHt0tQY69GYXE6qYIkf/eHHHpzEfvK8x5vRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd3xQHFH;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BFD606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 01:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd3xQHFH
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so228351a91.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 17:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796348119; x=1796952919; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9Xt8kNogv83oPZ9n8rUbhY5STGzzYVcNbRTQlskmX4=;
        b=Cd3xQHFHMIteqYOPrF+FFsluD10ub1nLkB+I9uvsP+FuKQqd7zdl/uDCHeFiA7j6fS
         5Mx7tT5LvxYnbaEGmFjibxvirdD7GxMKNPwXa8aqY2pC/DJFlyrb3/hWjIyXjCv5odM5
         T8jl5CsACBJVor17wzMIUj059NuKj/5g8wV+by+cTYaH5bTyuKRJb49VKj82M9gxqK4n
         /eioFQ6zkK7Zjjltf8fiZJJ9MqPC//Y3Jry9+DUL3ssNq1by8adFvcCDApiIPqsJj4cQ
         kz2RNCDQcUwiDIOUSxjdfY5jj30xiWn3d1yq+USfMoFgmihBOYgP1sAYRIJFa2s7kwKP
         K9EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348119; x=1796952919;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9Xt8kNogv83oPZ9n8rUbhY5STGzzYVcNbRTQlskmX4=;
        b=zGitJ6eEhrFH+nO5vzwVzxYyURDLbi2dKlXyVzqflMDIINmfOFLLeYJ1DJxHouBkan
         nTw+slLlyRy0zWVTKSIuDDpZizMYseqJlGAvppaXxhAcvmhENmyCyI0hylBqmlijCGvO
         7n9Ki8ISsRxY0nk3H+8O35PRGzSZIdycCfkHrFKhD85LhGOS5VXdMJJj8CPLdezXu7x8
         6pSofj9pvO1J1n/ZNaMJWtYXWmMkPCcxERqXYpAZggHX9FMjt5cPMcGhgZ7ELs1QEuCc
         yBY8vEWeL8hg/ABWPArJ2F80n2ACoquirVcYUZdueptT/HkRc3Es+1p7V2Wc2P5RTkNO
         lAxw==
X-Forwarded-Encrypted: i=1; AL+hErF6CuAumYjo49FEj5o7zuk66IJmgUa5SKea3HSBmzyeX02Bd11CRJh0FK1V44X0fFpYcTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jzi9m+jfw0Y7yUvg8qEgWw5PXqDO0yAVqusRO4BXtJgVTOpDy
	0S3AOkHYQpvPjZ0G6W3pdKrZUmRDZRMa0CkQbpp3s+VPQm5+NXIXlyTA
X-Gm-Gg: AZFdTZdpdTIcP5ZJ7Np+sG8C49/KIKo+nVx9D8C3Q5mte0Y1U4gQiDRmgocvMVGMS1u
	5+QCv7OZM00k4JBI41DssqnJ9OUnEJnaxkZ5qXdHq0iqxabh4xcgrGXpsw5MBfC04bgpGn/wgU0
	NUACB3X81oRNP5rkJGpXIRgjJFZWRfbpULO7xU+VxWIUolqBYgGDLxI1EufalPqqWagbM5iqSck
	wjB3Qj/3mh7SEizE33Ci6g3heG7+9rHrYCfYsPM0VMeD6T4fDFh9NCn6RqYzAyMarltQCc/rQrx
	P/SuoEX91UVfK8i2769RN7QlFbaL+VXi75xBPBSOq2cEFe4cm52OFWoaOcZTu38PpMI4cEXgJRj
	fsRKCFmyqDhz6SYYRoppezYGqop1i5zqLaF+Vr49cnvO5ffHnWVfG3Wu21pCLYH5OhDMwyLSsmy
	TmIFrcog+mqfSfekxtzIsdXShK5t3TTi1TFErxt8HT12je5R4bgAHEkhRZw0H0QD/ca5nsk/0Gq
	4r9oXUiv7oe7XuIWDKGMcG4Fa8nFmSezdzkac0ZYHnbZg2ZwX7PQYcjzT7j0lhK+xP8MvsVXrOD
	/EgxoosTYK8lVnB1vgI8dh1lzQUosHrCYfFgzzUhB7rAYHpoW5Whu7t04n+TerU0Vy0kFg2s0LA
	lHPbO5nlyeJC9gIUr6U0FwJtXSqjjA/iz8f4=
X-Received: by 2002:a17:90a:e7c6:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b5e0622a1dmr295341a91.26.1796348118809;
        Thu, 03 Dec 2026 17:35:18 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de13b15csm535984a91.0.2026.12.03.17.35.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 17:35:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 01:35:17 +0000
Message-Id: <DNBK9GX56BRZ.16TYM14YSNPSF@gmail.com>
Cc: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, <andrii@kernel.org>,
 <bpf@vger.kernel.org>, <yatsenko@meta.com>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hao Peng" <flyingpenghao@gmail.com>
In-Reply-To: <CAPm50aK9vG0dzsn4J-LeC5BFt2d5R_Yy=wnwgnwZqpTUaa2ckA@mail.gmail.com>
References: <20261130140332.80373-1-flyingpeng@tencent.com> <DN92K6ZOESRF.3F4B146XQP25R@gmail.com> <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com> <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com> <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com> <CAPm50aK9vG0dzsn4J-LeC5BFt2d5R_Yy=wnwgnwZqpTUaa2ckA@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 05:11 PM Hao Peng <flyingpenghao@gmail.com> wrote:
>   │ keys max nr   │ fold.     │ gr (new)   │ gr vs fold     │

>   │ seq 1M 750K│ 82.4    │ 20.1         │ −75.7%        │
>   ├──────── ┼─────┼──────┼─────────┤
>   │ seq 1M 1M    │ 79.1   │ 18.2         │ −77.0%        │

Same as jhash. gr scatters sequential keys over buckets[] too.

>   │ rand 1K 750  │ 53.6   │ 47.8         │ −10.8%        │
>   ├────────┼─────┼──────┼─────────┤
>   │ rand 1K 1K   │ 61.6    │ 53.5         │ −13.2%        │
>   ├─────────┼────┼──────┼─────────┤
>   │ rand 1M 750K │ 20.2  │ 18.7         │ −7.8%         │
>   ├─────────┼────┼──────┼─────────┤
>   │ rand 1M 1M   │ 19.4   │ 18.3         │ −5.3%         │

That's about half of the jhash cost.

Pls rerun the table with the diff below.

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index b849110..d882de5 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -4,6 +4,7 @@
  */
 #include <linux/bpf.h>
 #include <linux/btf.h>
+#include <linux/hash.h>
 #include <linux/jhash.h>
 #include <linux/filter.h>
 #include <linux/rculist_nulls.h>
@@ -3025,11 +3026,18 @@ static __always_inline int rhtab_key_cmp_long(struct rhashtable_compare_arg *arg
 	return key1 != *(const unsigned long *)key2->data;
 }
 
+/*
+ * rht_bucket_index() takes the low bits of the hash, so fold the top bits of
+ * the product into them. The low 3 bits of the key keep 8 sequential keys in
+ * one cache line of buckets.
+ */
 static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
 {
 	u64 k = *(const unsigned long *)data;
+	u64 x = (k >> 3) ^ seed;
 
-	return (u32)(k ^ (k >> 32)) ^ seed;
+	x = (x ^ (x >> 33)) * GOLDEN_RATIO_64;
+	return (x >> 32) ^ (x >> 48) ^ (k & 7);
 }
 
 static const struct rhashtable_params rhtab_params_long = {
