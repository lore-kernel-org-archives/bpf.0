Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363751;
	b=uWsBrbsplyAI12mbHS1mxN3E8HGoCVAt3Ce/nu1B50fvQG1gEJRHEU2aMopPWo2Vkbws
	 e1qkLeXUarpgQgWMAea8NuKaoG3dgzkPNbAy73seRj5BGpgmLwVnpAwq7umYT83QkHOch
	 k98V944mtFjqKt0Hd5IQUG7+MDqYCceI4JQ3jUBrRG024SRVrHDGaqeBQ9UdjeKLXEX+x
	 SS9lg8mA4icUyT1ybI1AywYQGRW0MuIiAx2DTUOetfxupVf7MZyACE8aYu25/kPcOvYC8
	 yYVTPDFdJ1sMG9GgGEERHqGB1f3sG/DRc/ZT9nSpXiV8dHU7JE3eQe88e6CvTk1zlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NTHuJCqV17zug8gAxKcRKGZ/8A7EjFoR304g+7i4mVI=;
	b=qwwBnddDcBWoPlYFEWAmgWWY/0kubf83U1xU02qfFNy/4pVgoMe28HLNvYr9Orw19IAl
	 /9GUf3tv/lDKK1l0QcZGx8SZY7rnFmkL0XDC5tPnyjyCdliPFVeF34psEyis1Vv92YUOY
	 mnx6ptzzkPcS4EEbGQX0Y71RzhB8iFFEj9MBnSZws0VWQG1gEFSytCXQuD8bxbuwwKcgM
	 QaX8y28lfLEbIHTGM8Xq0JRCPXrjfBbEE2sDBMmFEQc1h2iJuwMUkpEhTOm3n2ylV14Sx
	 csSSH6tVgOhbDg8cR1EFmDNmTMO+i8/+MwMhZBVWm5Al80rosztivcedVJBbtK2Nl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pae4ZucE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666E2606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 05:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pae4ZucE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso4696985e9.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 21:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363749; x=1796968549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTHuJCqV17zug8gAxKcRKGZ/8A7EjFoR304g+7i4mVI=;
        b=pae4ZucEV3Ytum5DckC2bGE+Sh1pnWb1ZibAnWF7Mvs5N+0Z6r3evWTt+HdJ6GO2Sd
         Yh+sL88qm9VoGP+YQpFE7yBjBn0sxwNKDFEuv2RIxmvn7EYuXC5cNRFRv8snl9QTOhaR
         3wS61u/m02+xcfD1VODq4+X2CZyN+RP4Nvv6h3El/e066C4zpEwcUnfk7YDMzVWfDGJJ
         hwV5tC2mARbJvbuRUEHdwV2ilBu1bgeIETnM1AR+ZMcwa5wAdc6QBOj+DGKx3/NkPz18
         MnU9ZVMrvmNAvpfWaEY65CKV9/YVvyaMsBf0p4VhoVtBUfRYqgZztv1uZA5nQOM9+7iY
         zxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363749; x=1796968549;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NTHuJCqV17zug8gAxKcRKGZ/8A7EjFoR304g+7i4mVI=;
        b=FFayAg2hl8aFgogXgfnw6muqUjtFqgePtP63w4TGndMASnqx96eoPJ3OC7aVMUadFy
         BEi9CCLab5yMQlY5PA8t3Zohll/TOylo2XyIp9tuD5D67EetV4/NtqLoZsyak6rbOYNV
         WRU7K0D+FzQ2N8WZ7+dbQdBNmpVRyFm06fdMiT8frI36T4cQjDd5fPBQYurwuiOpkhiq
         fojkQY6hcpzqL264fbY9H760GtaCGoaIo4QYvDKOy5bnL+eGmLWeOspNcwVzpkFMt4vy
         AFCXFmcCl1vweiK6fBFotWoHK5h7KrRbr/TaPFWETHZlxkEKPshbR1J5LPzrQW/3wKs6
         oBWw==
X-Forwarded-Encrypted: i=1; AL+hErHrYQlGxoDpaR90cH0A9EDk4WN2o+ksfUtgF/IOPUW6U+UiQ0WxQKpxK02E04JpBOgAPYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hTdTAjsl07KPVguVzkmTwLwfeD4sDlOTsCZBdUt2cnX6BNIIl
	0bV7LbP9wTGQlFy5Vazjb9gRbSqziImVuyuNcvzkTSFTKS/0fDU01XRp
X-Gm-Gg: AZFdTZcgGFe8SzMU4bFgbHNQ5mJyGmMOLd3SOCBPymU+smeCkbOYEFNN6+Mhj3q8Hqg
	rentHy4SYAVX3IPWTJP6XMvp/lcdNCUBjhOEkZ/D0e07WXKYwr6kQ0YuG6vqTD5kBaqFeOVJAjF
	gtXlHYT9y0omsORJTo0/Z3df1B2P3r4FxPwNjcLaEX+mAbBGR2F7y/Dvlly18+MT3jvtv1eqlxs
	A6bE922klgN+qgLnpflLiWQGH6OB1izjDclZZ5FTMm40T9K5BUJ6SdDbgZVvv6FWdjFA0yE8lkL
	UryR6ruqkE2JnA2MRAwNobXekVRjHPUz7uHSXPxsL8wm4HaaIj9JchPvYg8d0n1AUSMa3usnMqZ
	U5cKVxEXAspD+WfrSLyuXN+zJrucPQfwKuRjZondgCEnBQhMQb3Mt7M8l5rUcr6+TP7qX49PMs2
	8W4ikFlvg7segx2XIIiFGJzRU3oJYlKciOgjM99OYdeBYF04G+BIRp4LdgZHiEaU2JSZ5gGi0sG
	0EJ0iNSl9Q1iQsYAvKKzRRuvM8VwFQ8I4hM9RnkP6ldcJacMRjcDbxdYx+koV70JU6xzipPD7NH
	1S8bxNMd4+OwWfIHUUmDF8fV0pvFNoIm0Mn/FPfl
X-Received: by 2002:a05:600c:45c3:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bbeb8512b3mr13044315e9.11.1796363748756;
        Thu, 03 Dec 2026 21:55:48 -0800 (PST)
Received: from [172.20.10.7] ([148.252.147.182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm3432439f8f.57.2026.12.03.21.55.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:55:48 -0800 (PST)
Message-ID: <b90f47a7-4547-4656-9b72-be3dbfc1b2dd@gmail.com>
Date: Fri, 4 Dec 2026 05:55:44 +0000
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
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <DNBK9GX56BRZ.16TYM14YSNPSF@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/4/26 1:35 AM, Alexei Starovoitov wrote:
> On Thu, Dec 03, 2026 at 05:11 PM Hao Peng <flyingpenghao@gmail.com> wrote:
>>   │ keys max nr   │ fold.     │ gr (new)   │ gr vs fold     │
> 
>>   │ seq 1M 750K│ 82.4    │ 20.1         │ −75.7%        │
>>   ├──────── ┼─────┼──────┼─────────┤
>>   │ seq 1M 1M    │ 79.1   │ 18.2         │ −77.0%        │
> 
> Same as jhash. gr scatters sequential keys over buckets[] too.
> 
>>   │ rand 1K 750  │ 53.6   │ 47.8         │ −10.8%        │
>>   ├────────┼─────┼──────┼─────────┤
>>   │ rand 1K 1K   │ 61.6    │ 53.5         │ −13.2%        │
>>   ├─────────┼────┼──────┼─────────┤
>>   │ rand 1M 750K │ 20.2  │ 18.7         │ −7.8%         │
>>   ├─────────┼────┼──────┼─────────┤
>>   │ rand 1M 1M   │ 19.4   │ 18.3         │ −5.3%         │
> 
> That's about half of the jhash cost.
> 
> Pls rerun the table with the diff below.
> 
> diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
> index b849110..d882de5 100644
> --- a/kernel/bpf/hashtab.c
> +++ b/kernel/bpf/hashtab.c
> @@ -4,6 +4,7 @@
>   */
>  #include <linux/bpf.h>
>  #include <linux/btf.h>
> +#include <linux/hash.h>
>  #include <linux/jhash.h>
>  #include <linux/filter.h>
>  #include <linux/rculist_nulls.h>
> @@ -3025,11 +3026,18 @@ static __always_inline int rhtab_key_cmp_long(struct rhashtable_compare_arg *arg
>  	return key1 != *(const unsigned long *)key2->data;
>  }
>  
> +/*
> + * rht_bucket_index() takes the low bits of the hash, so fold the top bits of
> + * the product into them. The low 3 bits of the key keep 8 sequential keys in
> + * one cache line of buckets.
> + */
>  static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
>  {
>  	u64 k = *(const unsigned long *)data;
> +	u64 x = (k >> 3) ^ seed;
>  
> -	return (u32)(k ^ (k >> 32)) ^ seed;
> +	x = (x ^ (x >> 33)) * GOLDEN_RATIO_64;
> +	return (x >> 32) ^ (x >> 48) ^ (k & 7);
>  }
>  
>  static const struct rhashtable_params rhtab_params_long = {


I tried this variant:
static __always_inline u32 rhtab_hashfn_long(const void *data, u32 len, u32 seed)
{
	u64 k = *(const unsigned long *)data;
	u64 x = ((k >> 3) ^ seed) * GOLDEN_RATIO_64;

	return (u32)swab64(x) ^ (k & 7);
}

which performed a bit better on my setup:
keys  max/nr   xor     jhash            GR Alexei        GR swap
seq   1K/750   81.86   52.90 (-35.4%)   63.49 (-22.4%)   72.34 (-11.6%)
seq   1K/1K    81.32   51.61 (-36.5%)   65.86 (-19.0%)   72.40 (-11.0%)
seq   1M/750K  76.91   19.07 (-75.2%)   48.72 (-36.7%)   48.70 (-36.7%)
seq   1M/1M    76.12   16.52 (-78.3%)   44.74 (-41.2%)   47.19 (-38.0%)
rand  1K/750   67.45   51.09 (-24.3%)   59.08 (-12.4%)   61.22 (-9.2%)
rand  1K/1K    65.89   49.44 (-25.0%)   58.20 (-11.7%)   58.83 (-10.7%)
rand  1M/750K  20.56   18.57 (-9.7%)    20.12 (-2.1%)    19.97 (-2.9%)
rand  1M/1M    17.55   15.88 (-9.5%)    16.92 (-3.6%)    17.18 (-2.1%)
