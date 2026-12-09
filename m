Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860252;
	b=XxF9O8GHQwdkIUEPloEnsNf8KPVW/dKWUp5omuhOv2HzpmpsVfWK020kbesTaPeBal4V
	 sG+qn5IdPS0HgG6pfbATFQnq5afVCDWrAvnNhWswz4OiLgsU1RLo3d8aUTaXVUiE6Kg8h
	 N3yakQdB/rG/BB12DU2XJaD5UlYoH5ncvE4h6uUv53QO3NfWQmazAPW98vFdV5i5UewKq
	 YEB0ZrMZQ1WvvvaUwWsxGeJ3F1Hbrx6zfBVpUemARVXZSDVpbb+TSOIyzTiCLp9ASLztc
	 Tgg7j3YdBzWDUfTJefiRbM6zMgkQAybgzrih6dZWieOF7VbaTVUWEVM/uhhAoSZ4T8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xrxaTP7WhY1WI4WxXKaJciaZ51skwNajQoLRFPyGBFs=;
	b=ypRqqXLOqKRMXMGB/Od83w+BzXfMrpjo8BmnJia8Suib2h/UGrsbh9OvohgIaDlF+/zT
	 fwmI5Sl7FuPum+SNN1tS2e4UxmCUgHkFG2f3M70j9R0flxxXazfMekm/agydgJt5mWb0/
	 XNQDH/nPP+foZvDGoOsr3CQxcVHebkVc4dBngP3mJbw14nXECxq+X8VWO+AblNE5ZSNQs
	 maJI3H8qUhEJDpMIzwQ7/n20yT/hUjml2D8GVvp4Xej+5L771NxVWFHDGkJWh2I1QO6bT
	 B2iMNS/WWmyvFqfCNcdM8O3l87uwPK4EtA1w3ExI7jxP/Q3mtmF5fIKpwsomgPBtn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JacCp91f;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA64F606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA64F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JacCp91f
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso3042962eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796860251; x=1797465051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrxaTP7WhY1WI4WxXKaJciaZ51skwNajQoLRFPyGBFs=;
        b=JacCp91fy7V9MX9RHyFaevknyIyEhGTNjaQUwaeQDIjozmYqCWHd7VoIxpsxFa0qow
         zyroh3mED4ZM3/zx0NkUOUBUNEsXyWMSxxiaSjYvwLZ04DO/MBUAgWJHG/vIEL9P/78J
         sWKDeM+VEFPZlMlZqqWsG9qXWi2gSDxSi9appeBF2dLeM+fRtV9X3vCV7qfFQZYnhAAe
         5qbgLIPuQQM6kyfozIFE84e1ybk114Kh2OqdFrlGx4N4ffdGw96sFZ72gNp/22zkEBxl
         HLMPBTJ2eqzpKlhNpos1xdVw4ikMqOd5lwGpfwT1mXLDKrpugZOxwpE98qTGkphbuRV1
         f/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860251; x=1797465051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrxaTP7WhY1WI4WxXKaJciaZ51skwNajQoLRFPyGBFs=;
        b=aMuqZllwVa+3TEi+R4u+VrCEM98+VCt6YmeXBZ9ownrgRVzNcw9Nueu2Hk/3Esuynq
         UUdDKsGA7ZaIDKY65PbVYcu0iGZBlVHA09h4ExFAD6HnSMA0008xNZr7ipKCN0Kb6Rh7
         rJxP0zO2S3RpHyWGmDfNFM1/bDostDw/sYjPkzqibqg/nWnFdpqnxTv84aEn91W3OBf/
         FovoPc/2ZvOTjS+DGA7Mqc6lmGKwlk2XNn+MO8ckFDqRQbU9YU1iuNSvCKwXOzr8lmv9
         KzdHDqwUdq/O4T8SO5HeSPkGf8FrYRoh8Cn7B59qHFHVaefh1uE558IOLyIuAB9PExTt
         ynqA==
X-Forwarded-Encrypted: i=1; AL+hErE6XD8b11uqy5Lht5pwX4bioia2JJkpKNAhVJAc0y/6lCrywwvK6eMceyRE3BoAAq9KuMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbyPsvTO5zz8GOI92Yg4QD0B+pUEWb7mwB9kKQiYVGRIU3pLUq
	LRdkFv7sYk0/3TnTs1uofT4R+wXNSjRH43yXjxCGQXma4i7g/jPg/nTtPWTGf0mciSY=
X-Gm-Gg: AZFdTZdw2EbTrFrwUuhLc/cHAosY1neWURzGzpIQ/elbk49DpnwS2zJLNZ9d4R3fjmX
	xRmaqdXJa1JjXmGs9A/mP6p/e542UjJu9XqGg4zglzZ312zdeLnBj3X7yjAcd/U4G9H+HJjgjLl
	aP0bNc1+MpoBWWKe0qO6DeZawaJ1MDqLQ6kFYiS9J8Y8syPcvjdFT7YSetjcJij3TA4UvTguYqb
	OJLpczFZaoSjZe34Hs/K4oxFCwJ8+vPhUt84dT/+sVG7LCenXj4LYCLoCufbl03ufcCoKS0D5M6
	t3zCunPOaxqY1TxiKDYgNqLu0vlDjSgWAAVH/llfhOv0Nle8JXE2AcugREtiY6iFkn7gZTwpMpv
	IBUoKzr395uj9YlFx7eeUytXny5k7FL0/tXqJw2EdEWyJUK7KJ2gzzYyb3uAnS9nnJoJEaE7vpO
	4vv6kjG3Jh0A6JkvA8/Eydn8SONXNOVeOS6n5e0f4g3dUpUEemaiyLbnrtd88OkZ+nGjFzXxKFz
	P3Y8zgHiw+UY64SWLt34X9ifOjBY6GUyPpPHDiCSYPke9kQYAi/qZlpob5JlzIN8SEqp/9FJv7E
	k8s/jpt7LA9OZ/gpgHthe3aV/1IR+g0K2sSqkYMM1tDmf/8/66ZeOe7jbFTuClA8h/lQYb1MHfH
	A6AFOdpJf+6N2RyigB/uhZMHJ5yfNCeO07qoVsUUUcSiRcds=
X-Received: by 2002:a05:7301:4205:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389bc5edd22mr3976584eec.36.1796860250723;
        Wed, 09 Dec 2026 15:50:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm12664397eec.1.2026.12.09.15.50.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:50:50 -0800 (PST)
Message-ID: <72f35cbf-b1a7-486b-be81-8344123d5866@kernel.dk>
Date: Wed, 9 Dec 2026 16:50:48 -0700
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
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
 <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
 <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
 <CAD_UzBOV5E5jQNJuf==evBE_W=O8nnU7eDzCUBhL+-2gC-S1mQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAD_UzBOV5E5jQNJuf==evBE_W=O8nnU7eDzCUBhL+-2gC-S1mQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 4:48 PM, Phong For Work wrote:
> Hi Jens,
> 
> Yes, happy to turn it into a liburing test case. I'll send a separate
> [PATCH liburing] with the test under test/ (using the existing struct_ops
> skeleton framework), with a skip for kernels/configs without
> IO_URING_BPF_OPS or CAP_BPF.

Perfect, thanks.

-- 
Jens Axboe

