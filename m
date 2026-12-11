Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958100;
	b=K4zUrrj5ByAppIQzt6L9Ha1O3rn+2HLXMNHlscbPQtuxgvRK+DTy8upAaUkCdv6krs8G
	 YyrnhF+dTZabIotQsx1YiX0lyWYrupdX5uRvyuNO3QiLTJwUtJwKIv3afY5QBaR2GxrPb
	 lhg6m1Mdgf2nsnET5/+kQGmG9Ct7b8NPLKU6EWGPUSNGoLPYLtipGjx5o6ffCtIS0pTST
	 nYO2Bwj4jIc9xvcqHxt16MLsZS/L+yJkfkQEq23qgTBGpqyPEHhNDQjz6hLbaZ8BtGWUk
	 E4wQ8o+pD07fxrnv7L33A0jBcxmRl85z31HfBFhgUHiOcgQA7G+uGnpCHTcQLnb+L7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
	b=YMrKHxoctXwwCfasUbYydDgbPHrSHvjcUgcp0hTM0fIMcMPwj6iK3bavwN0Z+qnc5Uxl
	 CcYk48pNLR5wuwSOOdn31ddZRO4WU12rehrdNHEim1N1Yn6sGWDj4IA5QjieQdUSE+yB1
	 1izERo4CRT20NjaMclRR0KGe/bWTZ5juMItd+x6EyJo0OG3mG5ssSxZTvQV/z/elqB5rJ
	 PCNaAPPZ0qyuD+Eb1wIUC9l9TCx0QB+/gL8u4b1wvS+zQo/WZ8mLUhW2cs1O6Sb/4qCo/
	 BNF1PDTIJ359Vm/7lQf1QFjqyTp7yjNM3OT3keXlJ35t/Hk2MJvTnz7pWGDWmJmjR4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiQvARcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71419606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 03:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71419606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiQvARcd
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so3712a12.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 19:01:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796958099; cv=none;
        d=google.com; s=arc-20260327;
        b=TMO1DBMmy8BC6O6ZlxLxvvfX4V7WbhwQr/N27NRL1s2wSB6oRqZuJ6HZIY7mlbbFaD
         tzBNqeRBpTCnQD7QlVzrlu3tHaDWu5IeylRlv3LpTerstrm+M55DOiCIJQAJU9/SHFJU
         F7hKi8YZbRUTTuSBxdu8mfWuizFZHhH8H9jbs7SpFfCwa6Mc/4UJpjh/jXaCPCQEUIev
         TsPDLa7AEGFLeg69sTKa3ft/MPzjAFWTGCl0RGUA2EwRFhAM3ipr5JK2g+0Fu5l1WtDT
         ohBDMHNlGCfOn3LRIySDSJ83aNM7B2T35Ygr4CnyKRmTA6lEeR3Hj4yyX6NQOtzwDFQD
         Cyew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
        fh=/Nz23kKkbcuu9Mb/9I/t5zckKsGZ2LBWv0Jz24bv0aU=;
        b=nR6fpsTaZDQWSmy1cqqxmifwIQOppFtQ8hHlAibmw2Tkyya6USWirAJ49H4EUXYrX2
         Sn+kZwuzX19SIWncI+x4LfwkBHZxYyVFYSnlTqY7mEl/Y8qrjSZZdrZamxS9citXVJnG
         kCuD5zKKz2YPkcx+5jt4/zvQfp+43I0G9z5WdZQjBAzmQyneKHJH0qAPVhI3ivom7idF
         l1SiIxXjontAh5Pd+3qAutqfcKMgJkIKKpcGaoGBvGLtzwiZFwg/w+MS+ovzU8iDxs9w
         Jdl1WIOGMDEGe4rtbTqMWkgIgTvfiavD4edguW+ymUYOO0ccoR0WwQbs61+YhaLfnM3z
         vJvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958099; x=1797562899; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
        b=YiQvARcdZEJvr3pjsnKJ8YwQGXHynpecDnkc18Emk+vy/33Tp8VBprLKrENGhx72bd
         UdtKmXxPAXPuNYPv0d3YHixp+6xZnh6CxMv2HMaONiB8CNEfilKo0tLu6DkHlwlOgj4l
         3ckGao7OQ2B8dgYkT6tV0pgIAYmixKFszn25bUsNonsk1R2aGVlAOscCF/AEjVhSQAY8
         J3HRLxTVoV+p3+qwcXJejnJpvli0Q0NG1Roqwq+VQlM75er3DhBoGKow8EUmloNYOgrK
         eLhIf0noxTqTHXZSBZlKsIsjjuAwgj49HxR3n7fmKrybgNtq3u+8LlpFNYG/QVs3kBs+
         pz8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958099; x=1797562899;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RU/YNBfcGpqQ7tkQAvzn42F5Sb3fwjwg5Yf2BDiQ5io=;
        b=trpPtN/JsIZ9X+Ds9AMFZh2JHZxNt4Et+lWw7JmYjbG6ui8T1hgvrAPLdaTjzvLqys
         nhtXC1Fe17DdDFnM5WzmAUyDskfyKrgQnCC7Icr4QiYPOGpxPgLMj54a1oDLAqs8RpQZ
         oQh95JH//v1kqiLQYh9hpACsc7gfaoRoyepOTSSUHcu3ZrWv6HeFLV+yUCBdqQti/vjl
         vC9arpQhcnGxITQJJPMooL433oBDMll37vf17YaEMVqYDBOqBFkB5vXaNjqUkfxUy3nT
         3IFw+rjfFjLrcS+clDhmCQ4qZPMztKwLnxWgocUsYpCxOa7cWMr3l9FnaPIt+QcgRL1G
         Hx3g==
X-Forwarded-Encrypted: i=1; AL+hErH73oY6tWW2kqKPkETIvh7n/NUFgyN+YEFxn5l5wOZsMbOItywGPIpDS9QtFPwDHrPFX2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFixt2JWYwBT0/40IeMBnC4RUmqd6Xnza+gFbdOxZgBLPI/uiIw
	3wCBWVDV1/XJdka3Jv07JhMFtXIllCQyXtob5u9CLeAw2zele7IIxXDrL6+FypPTQ3lFneGM6Wz
	jkGyv+ofnFE31zBeDGW06LiBzQSsJmyGi7zMC5zx7
X-Gm-Gg: AZFdTZeCMbcOOAWey/oFkAv9iuA4xacxtl+xZurbJFiIWSah4K0jmr4jLZtaYGIruP2
	AGf1untbp5Ov2kNS0XFTlJ6pZ59FOWOLhPUwcj4wUqnJPseSZLAU9agYLTk7bj4kW+hkzeghWXy
	NvU1i1v320Cd+PH9AYiwZj/XWYaQ/aY+PT1Q4ShHMGdfg+G+xg6Krj9cRqnKJAuEQsbD1adLgsM
	fRwXWSZfHEFIFe3gzbz3Bmjm02iu8Z9ySE9wPHQR/VD0xvsV8uWLxGDhTdWWxxU19lK5JpGH6GQ
	1+09kqETAR5tHx3clm8Ag0jLWxKR6gAdo28rE3HzYB5plMSP6y3Msx0vJdQ64W39Bl5ixUhvkoP
	u7re9yWl7RnxzTFEn5Y4DWrmhzBVmkwUFUUJBF05+ksBXs/ytAH4f6sdRvdNpxa+uhpOAR4hGWA
	2rtUpMuY7aBKW71ZpR
X-Received: by 2002:a05:6402:a6ce:10b0:6bc:c231:f8e2 with SMTP id
 4fb4d7f45d1cf-6c1c458b79fmr10221a12.23.1796958098393; Thu, 10 Dec 2026
 19:01:38 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
 <CAHS8izO69373w4yb07+KBAq9_wo1XufzGYkz9zmVzDQ-o2HTPQ@mail.gmail.com>
In-Reply-To: <CAHS8izO69373w4yb07+KBAq9_wo1XufzGYkz9zmVzDQ-o2HTPQ@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Thu, 10 Dec 2026 19:01:25 -0800
X-Gm-Features: Aa3M54puMWNkbjYPH6nnhm-Y240jPMr28dessCgn-y_fGr8-PwB0hzYz6XJUO1s
Message-ID: <CAGWr4cTKO85r9HiXLc5+F=nojfSZCi5VA1ChfLU=SEV1fz1Y4w@mail.gmail.com>
Subject: Re: [PATCH net v3 3/8] net: gro: do not merge skbs with mismatched readability
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 12:21 PM Mina Almasry <almasrymina@google.com> wrote:
>
> This check is probably not good enough to guard against this bit:
>
> ```
>     } else if (skb->head_frag) {
>         ...
>         skb_frag_fill_page_desc(frag, page, first_offset, first_size);
>         memcpy(frag + 1, skbinfo->frags, sizeof(*frag) * skbinfo->nr_frags);
> ```
>
> We need todo something to avoid hitting that issue too, right?
> Pre-existing I guess? But since you're fixing the mixing...

Good catch. Changing that to
`else if (skb->head_frag && skb_frags_readable(skb))` will make
unreadable skbs fall through to `merge:` (chaining onto frag_list)
instead of splicing a page frag into pinfo->frags[].
