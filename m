Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643632;
	b=yW00IAIzTipX6neO4pBgAH0LihNq2EPyCTmIa4aDZZy8wBW5JuXCopGvMhh7Wb1wGbzr
	 4V9lSEXKmQqsjqudTprcBsQm8IKjmBQ/4+8HF4w7tw5RN/Zpre5UV9tveTiyFfz5LR7WS
	 H3i3TD3fGAbkU0jKCTR32rRSX9cfhoox5FHMXthlmFkvxdEgJ6N7BM3/xaPEcFvhTbcqj
	 iLFFyYXxQSAQxpffUhB3KH46ZjUt2YAcj/dT86sofedEfq5NYOMC+LthVDIQXrjcfxdTS
	 DV2FGTnOs9wCB4Dz3LHoc/nb/UxeCGekl3OXPKVz15cjKGf8fRMemTI2H3nJ7vW4e2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rXdegbsewmj2qc4zsGlL2EZwBQC+WYd0W4HT7jcsorE=;
	b=EYWj/sZm6EBmAs+8kXf6Og9ecRVEtu/ysCCJ4Ty161xollnxvWxhsvMcIwh0MsRCK6td
	 0eV9Ouh+Aeb0FkcxqmwbCutx5RcW4n4pDYr3a+dUOXOSz1WZpkUbon/RTtD5gXGhB/pP4
	 JvWy/WksrgdIlcxxTdNXD2O/aHKoEps69d7dgiDv1WMujzrbxuvZPXCPx2JAo6P7tNfNJ
	 1orRWuCAPwcL1iQAGVSBqhmUyWs3zyqX83yVRbOSl+EBlo4mWUnW99ZBcVNWVqcl4t6+w
	 akBoLDnuhIWi/af/YkFriJ7P0SHmwLWgCwrWm/XB/cdEYF9ZoZYex4BPi7FHw6mUJ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xTj/jLll";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C0F606A682
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 11:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C0F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTj/jLll
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2684700f8f.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 03:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643630; x=1797248430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXdegbsewmj2qc4zsGlL2EZwBQC+WYd0W4HT7jcsorE=;
        b=xTj/jLllkZHE01aRXyJNzR+FnPQpPsJQRjy/ep/lbYkystnN3tZO0yKyRV5x1jJXY7
         3lfAxskho6xyqEfpa4Ug62pqEGg3GImkXQ8b09CZn+zBawAqanG+Lp5Sq6BuuvlPtudW
         RkoOfAPrC6skWlj/ZJ6QvgccdRybYxmJ2vsgayH4Vruh+CFlkYaEQD6op8GXq0iOBRBE
         MmlRiYdB2jps8KhtqVaK4r0XZivbN/dCKTqP39GourKOUIoquuhpbaiWY6Z17rBssUO5
         vc1rYBYub8Co2pCdRpZQsjl22Jltom1t/PjawGNs5lA4EEq8r2oO/HCjpdyyeKzkcKAi
         2tKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643630; x=1797248430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rXdegbsewmj2qc4zsGlL2EZwBQC+WYd0W4HT7jcsorE=;
        b=wLBob2h1cNbPGGI4qqxZa5JCaI4D8R/ekqxoaxgfs4aYpPwyeZp2bGvdcvTOXrOLFt
         IY7azEi5kePwQhCubAwtL7pKor6FNiNDC/++rfz6FJcB8wbtOSntD2JySGS7cvCI+H6H
         Dy/j2Y/FbN0vk212tLQhgLxUO70sOBLDmQbOleuhPU6GLhpF2PyIqKfeG3YhUf9CTxLg
         IQnzbEB5ZMVFFfHr/3XFGB6jd/3wjU0gzy0PFeFzFnq+8nW2aZ8v6lPqg/XdDdIH5Q+f
         SYoxMK9tNGOoRL1rK8LF5XdRy3WEmLjczdPPi3uscHaKf5y//1Iagcg6qnsVPKHW6wOl
         GLtQ==
X-Forwarded-Encrypted: i=1; AL+hErGqQomR9TbtANW+mniO5g+9E/r9N6hEZoPDUIQpvJ6DeSYJmO6riwSRqR/TjLXzWsvfox4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbn7Q0Yt6VeuFaZuYOw9FXrKbpDlD8LjqBKpfwqpsfdkzYZocJ
	K3yNFNm5AMeG4/Hc5H1tXKKSbtmxHD3Lxluu6EdxTwExh/kBVItRsXJI
X-Gm-Gg: AZFdTZeqY+BlOluzHfettk1LZhsMeab1VLxSgTzcmuiDti2qizWlOiKR0qs5eu7aSjH
	W65mV4mwFtDVwnNfoIYDNGxND4crgqc1iYZlntKOMr/nqSQO1cwDRXHUdL9+xiSD8iDVnoTJDYI
	J04Y4VNBJb6/XS1pLSzEVLSo0gX9JukWBLHioWup5TZ0qPYTwTUhqoQIYTfwhWcwxvryRoZFcp0
	bYg5DDjjFuIxs8LL2tavvTvCqyQtaLuV2AU6ysovIXQOTrxYJpHZAXt1EPDmzkHzJ+kXYlZQP6S
	Ddhd4oeNp6zw6ZR/omUBPMJPDk/OFGcn440GLjoDXzl3uCGLpDx5hVjVD5BbCjeFw2RF0I8kmu2
	lbWBMRKd3UwfsABJvFQgBHbDpwSzzME/xETGjQZVugP8BKYcWuX8qI6wG7lEqK4bPZP32V5Xwk4
	l7YAz+YzkQAIaEacUGAq1kSDJ7ApUVM+jpi+Vo8PCTYPeHEcWhZYCRPyCTx55/xa3nfafjqOqaH
	dI5atS2yaD+VqpRwL3osMgWXvVCFjZUdjcvey8yify1hkV8p8N5glQUIqZeIZXViO6HRM65Wg4S
	sMcIWv93o1dDvVY541UbTx6fln0yxHnJ1ZbXpda19U7tMmlTytE91q5jApI6txXAiB1YuRHL0v1
	qLYUgfUY8
X-Received: by 2002:a05:6000:480f:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4d1ead4f94emr21528804f8f.32.1796643630068;
        Mon, 07 Dec 2026 03:40:30 -0800 (PST)
Received: from ?IPV6:2a03:83e0:1126:4:b9a3:38c6:be18:8bfd? ([2620:10d:c092:500::6:a65])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm128580f8f.42.2026.12.07.03.40.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:40:29 -0800 (PST)
Message-ID: <7ffd744b-3cf6-4ebe-a02f-228efb81e1af@gmail.com>
Date: Mon, 7 Dec 2026 11:40:29 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Hao Peng <flyingpenghao@gmail.com>
Cc: andrii@kernel.org, bpf@vger.kernel.org, yatsenko@meta.com
References: <20261130140332.80373-1-flyingpeng@tencent.com>
 <DN92K6ZOESRF.3F4B146XQP25R@gmail.com>
 <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com>
 <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com>
 <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com>
 <CAPm50aK9vG0dzsn4J-LeC5BFt2d5R_Yy=wnwgnwZqpTUaa2ckA@mail.gmail.com>
 <DNBK9GX56BRZ.16TYM14YSNPSF@gmail.com>
 <b90f47a7-4547-4656-9b72-be3dbfc1b2dd@gmail.com>
 <DNCIMB13WU4G.W6ZYJBTTNF5O@gmail.com>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <DNCIMB13WU4G.W6ZYJBTTNF5O@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/5/26 4:30 AM, Alexei Starovoitov wrote:
> On Thu, Dec 03, 2026 at 09:55 PM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
>> I tried this variant:
>> static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
>> {
>> 	u64 k = *(const unsigned long *)data;
>> 	u64 x = ((k >> 3) ^ seed) * GOLDEN_RATIO_64;
>>
>> 	return (u32)swab64(x) ^ (k & 7);
>> }
> 
> yep. Even better.
> All bits of k >> 3 reach the top byte of the product.
> swab64() moves that byte to the low bits of the hash, and
> rht_bucket_index() takes those.
> 
>> keys  max/nr   xor     jhash            GR Alexei        GR swap
>> seq   1M/750K  76.91   19.07 (-75.2%)   48.72 (-36.7%)   48.70 (-36.7%)
>> seq   1M/1M    76.12   16.52 (-78.3%)   44.74 (-41.2%)   47.19 (-38.0%)
> 
> I think it's almost there. not quite xor, but clearly better than jhash.
> 
> Could you do one more experiment and keep 6 bits of the key instead of 3 ?
> 
> 	u64 x = ((k >> 6) ^ seed) * GOLDEN_RATIO_64;
> 
> 	return (u32)swab64(x) ^ (k & 63);
> 
> Then 64 sequential keys use 8 cache lines in a row
> and hopefully hw prefetcher will do its job.

Yes, it does better on seq 1M benchmarks:

keys  max/nr   xor     GR swap (3 bits)   GR swap (6 bits)
seq   1K/750   81.98   72.49 (-11.6%)     71.84 (-12.4%)
seq   1K/1K    81.47   72.80 (-10.6%)     73.44 (-9.9%)
seq   1M/750K  77.00   47.26 (-38.6%)     62.39 (-19.0%)
seq   1M/1M    78.07   48.51 (-37.9%)     62.97 (-19.3%)
rand  1K/750   66.62   60.84 (-8.7%)      60.27 (-9.5%)
rand  1K/1K    65.98   58.28 (-11.7%)     59.31 (-10.1%)
rand  1M/750K  20.93   20.27 (-3.2%)      20.49 (-2.1%)
rand  1M/1M    17.98   16.41 (-8.7%)      17.10 (-4.9%)

