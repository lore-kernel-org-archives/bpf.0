Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068474;
	b=OiiIrEVy6XwvKlekiYACcobNFjNOsXBlO1J1yXGxb+0UAs1JbHNeNwICWVKIhetICW8i
	 XRR2WtuvWX47TPkxTXJo4y47dpN0KjfM147eASc7jAboP++xanAfimBwnlwryHr4inSbK
	 AAnmMgRFVjT1fFMU7ATAUJgHVh6jAh7X1+ek57EO7FtBSZyr4a5lOYkjmdU9Rd7VuoO3V
	 glIhN+R9T2nToGGdc1AGgZHkPz2kEN4M2bdkED/cJgHGQ/5IAuayojqCHXqfoT7b45OPJ
	 YryG9LeUQfjKXZzYbXQ+cKKlBO9QR1fAfGRoAD9lJ0rxU3wj+ycpda9kAmY2dVoiJYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/RwcPteLPeZBmIpXRAnm/mYQGUEBb6oBxHJfahyuqQ=;
	b=xNO9p36Df2PDy6VoiM424grfxroECrHzyqUspUoC53kq4sAzZnw94m6RC+zznKrv80ug
	 KtYVqEZmcfrz5AUNUfCZGlzsITgucqS4Rp/IY9yGyi4DwLj/M5pCTjraQciia3aVvr6gv
	 Viq9shT4KVEffYNNdTVDiahm/vE+GvVJf8mb+C0RtLzfnD+A7S4HLCxGn8NKQpgPU6tYS
	 dCKpMGowMZ00N0nY/LPYWHDCtv9bZhVkXvgVOqL/DWq50TeC2498kTh/sAD+n7X8vc1EK
	 hIBVVYVxiZKVkeSkRKTU9K3rofuFgo0hXJkX7EWjYjWRDrlW7Zmd4O4VXUa0RlhCUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WVpzwIRb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03A9606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 09:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=WVpzwIRb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so16595795e9.3
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 01:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797068472; x=1797673272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o/RwcPteLPeZBmIpXRAnm/mYQGUEBb6oBxHJfahyuqQ=;
        b=WVpzwIRbfHz6yV3QpW86ASYSSjIvfK+29KGZtk1ERl8XTxNAPCePekztPgUlbuAi++
         sHPg+uUK23UbddRIHbsFoaJR9nZeiBPtxtYsZCq15EGJW+7la1mI0uzW4pbess0iw6wy
         vIjEptR2z+tP1oN62oS3KHM0lTdTCu6Z+mQg3wV+DpJGkn6KMf4VZ9jR9zJrOAvpul3N
         JX0x/uW1QIixATDuUJjcD8POpWHl8uonLuxsVIx4CR94JpNRYaANJyj0cXimPln9UqgF
         CMPMABZb0/shK+WSTv0XYCmDv7Qxxnr5vYbTuWGDNQigJ5vuBo4WSH5rwJ6e00zz292B
         Z4mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068472; x=1797673272;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/RwcPteLPeZBmIpXRAnm/mYQGUEBb6oBxHJfahyuqQ=;
        b=zXW2SXS6apl/zALgH0h8MR/snW3VR5xVnzrb09tbGvhyGP/VMuZhtfgKyLH65IydXA
         zLn+T81jXByKYcbe4qSCp/NUG64l5cbjtgPjcskTWtTVsmApULJgyVzRq4dzNzEA6Xsa
         FS6vcbqGhFAlG7McL82981B+ut1pSB3i4iX+tl3RZxB1k1iEdAtAj+J6MrfNDgnTBAGn
         UUmfmq7iIZwc0ZygaHpdD/HS3qb1JluUFs3HiMIq8unHrVEw1mnadhKiyUs7QNnENzik
         vaqusXCXGAScHLLU6W+GF7UtLt/ITxF1Ap5nutHZqc13MGxMy0aysuI87SrRq9q7Pd4j
         w+LQ==
X-Forwarded-Encrypted: i=1; AL+hErG7akkVxBwL5qAurmP8Zf7SRIGg6/+BNUAk4SZKAa8Gu37pTFufCHtsnoau4U32DkDzxbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kONaJOVtj8hhSVBoA1WdUPrFLEjRHZZgWtqTigjs2qnyWsOaD
	t/ci8rQEgOdrpfIJsjNiOcq4VEADLIzi1iwogv7IXR95IWDSY6OdHE0zrAo8hr7sta8=
X-Gm-Gg: AZFdTZfDAK9sE5MmrxTp2c97CovgU2eH6ObbkWkSIPSttu2SaJldipAMRavp+rPxFxD
	o/gJyc3OF/QSytyElYpnYkJTjNRJd/qhNJcoZ9rI0MW0JmjkRQVriSoXA957KTX7yu1b69ctpS0
	dN7+gSzoVwGjD03az/kpsgWN+V/B2wXaYfF2A0YixJn6tRoVDVHxo+lef4n1oYlPqpxuGL7YfG9
	G4X7+nDakwNsuGU0iscJyrV8JJsFI3D/zppG8RFECEBV2RedF5QDia7eckYYtVrm7kYiNhDjXQM
	UtoaQjFjISlJvPD8YfUGHWX5cyF+3TQC/BtV5IHSIrgpK6xHtD71hPkvmK4d24OYV7pabMPvo5m
	Vs1tI7ZyYBtjmApv/AAGF9K8ZZJQWyTF9HbN9riMh96S21dkMjgp7XOvEeAGb0kp4q1I0wz2TsO
	hWDiz/HeS4V9AJkCYUXLh9f4rZ9qp8AR9vgUXlxmPy0TWQCHiJN7A8nFWA+HuC+GXacd2314nvX
	BN0ZAPcLw/QFFjJd2gH8H1MnOM020XB4rUaymbZ4imSV0EWYYABDOpdd0Zo3TJqqWHsZkfMR5VX
	nBeti6Er8q48gQpYzZQJZ39VMYIL4HNQqZgpGHPnx2x0XTg8KwyIjdmkHmeQeH5etYtu+9uLC9P
	kJNZu
X-Received: by 2002:a05:600d:82d3:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc3686ef7dmr13397165e9.5.1797068471526;
        Sat, 12 Dec 2026 01:41:11 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm160527615e9.8.2026.12.12.01.41.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 01:41:10 -0800 (PST)
Message-ID: <d030c052-62d2-44fb-ae84-f54dd792cd83@blackwall.org>
Date: Sat, 12 Dec 2026 11:41:09 +0200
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
Subject: Re: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com>
 <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
 <DNIEB6OZF3BR.10FIRPB11BCP2@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNIEB6OZF3BR.10FIRPB11BCP2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 04:24, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 02:58 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>>     loop, members in dispatcher   9.0  13.4  22.1  31.1
>>     v1 image                     10.8  14.3  21.8  29.6
>>     image w/o redirect clear      9.0  10.9  15.2  19.0
> 
> Thanks for benchmarking it.
> That's more or less what I expected.
> 
>> chain is freed when removing the wrapper fails. If you'd still rather
>> start without the image, I can drop patches 4,5 and the snapshots and
>> bring it back together with tcx/netkit.
> 
> Though it's faster I would start without the image,
> only to avoid churn when it's adopted to run tcx/netkit later.
> Then in one go one patch set will add image to xdp/tcx/netkit.
> Does it make sense?
> 

Yeah, of course. Let's focus on the core change, we can always do
the optimizations later. It is pretty self-contained anyway.
I'll prepare v2 without the image patches.

Thanks,
  Nik

