Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290303;
	b=dIxlwik2gZc9xHqrl9Huv3rRw4MvhafdcKYfWd/w4r4i7mzcooXCy74VgVrhySQ3NV5s
	 sXvOlPO8mWtmdKpxJU9lcZ7ydc57QrpnmFZsU/pvl8ROAqzuQh0fx0MTo/u6nAd8UJRnn
	 Uo8WM+zBcRhKasRZKktiL0XznZMm9hq/TiHq1hgJ98O/WNO1YotIMJv5lwKxwSpJtQvp0
	 3xQVM/6ZrS26RqBmPq4ysM9NDlXF7SSSNHIpCOurX7LHwiJJl+io4MqrjC5eYx0k9T4Sg
	 zqjP+NbU9S3zqvPOgqPckOMKc/3P931RFiee9jISYjger5wNykDBcdR11InT1e5VFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=FnNWQ/2uiF2FlG4+s+rHInt8fpiBHhqmQDqOsS3an04=;
	b=vuAxEo+3lNu/N4eLklVkxak0QhnGRls9XZsX34P8AdkqKZIBOqQFWZwT/cbSCchfkS9N
	 mf6iL00vPEpf8GpEjtNYTG31NcSwsPgMNWAOpCplHZOCfIkWtwznc8kmpXz+6cCnY1O2+
	 t5M/2rIOVsKkkVbatkGa9gn9kOibKwf1LQGHK2zGwEF3+1zKJ5Kv/SP2M/1c1uTwx4kf0
	 De6v8khzCBlpQEPT3By5OnK9D9pFyZuQ1VGZtvyGK0mwjjEH3XvVCPU5DY7EkDmNFpO2C
	 s7a/gZZ6wkt1BWDeUjxeAONWBiDolyv+sAuehDwKvYqhz1XVZeRHmlPHl0vhaJr/2DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgN8nElN;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B53B606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B53B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgN8nElN
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-74ab99038afso27068137.3
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290302; x=1797895102; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnNWQ/2uiF2FlG4+s+rHInt8fpiBHhqmQDqOsS3an04=;
        b=QgN8nElNw6ccNlwywjV12yD86uue8z2mJ/cLiq4/jMZanrHs/1z50NF199WOuKntlq
         x18LRXp8xs+v+DCJBPUZU2o5GleGzqMWwsf5BhL6vHXsu4qvNL7SeoPjpxYES9cCperZ
         OooAMYxdTK862ktzW8RPzExyZf0vnbn8X714tvLeFhpxXMbzZJ9/xBhpXAujOHHuMgxP
         ccU4HDx4iOvyExF5SSqBXNf3D0lD1/ZzbPrOmvaKX1Xwd9ocIR5+JwZmK8rc2O+gLEA2
         0QF9ns7MsuAmWprxE2p2kDVDtvojBd0TjDi72gbsn90GMqKgSXxzquGHjEnXh+Da9A51
         +LJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290302; x=1797895102;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnNWQ/2uiF2FlG4+s+rHInt8fpiBHhqmQDqOsS3an04=;
        b=ytVI385er2TPNeMj3Yyf+E9peimSAinPTuXpsB20vx+bOWqn0AlYJe/ipFNC0gBpol
         wdkz87SuEgurZvhk4EOtw3xeZvOL/Tc6qXtNfK7NsPr8kqu4ebHvPEzOylvLQqixa9ni
         LC7dt10jIaCbFMOaQirpTnWabFsDRVR80JtLflq2zhVd6E/iMQCk0V5WjQm06wwkWp50
         N2wHRppDM1KqKCjnbPxUq5yvs+tCg1tHqt8xfm3sfLMNVTyKMYutNLxleSa4ltZe3A1U
         Ph9CfH67vwUdDaqQsv4iMtQ+69ILI9xuv0JDi7tcmvAHW882VP1RruG0ozEre+kQcfVC
         nMMA==
X-Gm-Message-State: AB4q+uG3J+M5LCp/KqpmyD3xbm95M6yahdjSAsJqx4uj5wi1XfJK4TTS
	SxdV6gG+IZ9eW3aQP/2k1lgwTH52xDbSUHxp7dWLaZ5a1N1gYyPKqN2L
X-Gm-Gg: AZFdTZfxybvvJ/pfSb7iB8ck0UNOyg5q0GTYSmktK2Y6uwYFao89mT5EugG5MOG4cy5
	Gx1jvoOZ4/7jTMbipceRZxVHjvtpSYdFCk+BBP09uj3IyfqVPrQcZIFbKwc3AVzBpd7DiSW/93e
	oMlKwQXSuKO41fvHsyakO7YRRxHXWoY8HvqQrMf1Pl03t7zk43M2wBSwT+kqqSCsVivX06rFuSw
	vsQBluwzMI7hgJCBSzk3hNrXFPkA5yd4zfN/z/4pgsshbuJFi0i1xZnctyoz8IggdQdiepzi1jn
	l/rdRRN0SEa9at6A3ry5EpFAmvaowE+4eMyg5eLdr4cP5/EjkW2S2FFLKCqvZMCCQYc6JkJI5+n
	xAXMFUmAaEzN+//EErwaVAgjwn4FjZEpldWzEj28mqRf5lhmUx8/dv6R48FhWCt3hhQ8whr7lSO
	pBD5tmLDobZ6mtTO/MvuJj1sFusYlPAf0yFmCTAhj15MGpznck0GrOON11nLrwvZ0rHIFy622ca
	XTFcN0RKlfk+m3Hxq0mHVAWho5KWu1fJytgglI4BEn2j3RW+mCUftxgFNWudeE0WZNLLtk5srSQ
	TOql/wlWNYZ7I5RGbmqUgpd2kWBZ+oVW0VWuE8gBt2RsEs95keH8SEtwPfVX8cqAcSjSnElml0n
	tMIcXvHENtGG2MLhXNgyxQuYf34b6oZBA6w==
X-Received: by 2002:a05:6102:1625:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dbbf3a6458mr109559137.30.1797290301810;
        Mon, 14 Dec 2026 15:18:21 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm46483241.0.2026.12.14.15.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:18:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:17:59 -0800
Message-Id: <DNKU8BS52BB7.1DXD2AWEICGPV@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Anton Protopopov" <a.s.protopopov@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>
Subject: Re: [PATCH bpf-next 18/22] resolve_btfids: Prefer generic errnos
X-Mailer: aerc 0.22.0
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
 <20261213223126.3689016-19-alexei.starovoitov@gmail.com>
 <CAGn_itx3wZ_37WihCPy0vO=LDyw-DNSp7LdsiXFymx0ax-90ug@mail.gmail.com>
In-Reply-To: <CAGn_itx3wZ_37WihCPy0vO=LDyw-DNSp7LdsiXFymx0ax-90ug@mail.gmail.com>

On Mon Dec 14, 2026 at 5:56 AM PST, Anton Protopopov wrote:
> On Sun, Dec 13, 2026 at 11:33=E2=80=AFPM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> From: Alexei Starovoitov <ast@kernel.org>
>>
>> Some errnos have a special meaning for a caller. A generic errno usually
>> means only "the call failed":
>>
>>   viommu_probe_device()
>>     -ENODEV  ->  "the device has no IOMMU", the caller continues
>>     -ENOMEM  ->  the probe fails
>>
>> A program needs only one errno to fail a call. So prefer the generic
>> errnos, which are -ENOMEM, -EACCES, -EFAULT and -EINVAL:
>>
>>   the tag has a generic errno   ->  keep only generic errnos and -EPERM
>>   the tag has no generic errno  ->  keep all errnos
>>
>> This removes no tag. On x86-64 with clang, 4262 of 16567 tags lose some
>> errnos. A program that returns a removed errno no longer loads.
>
> What do you think about auto-transforming errors returned by a
> program? Say, for foo F we have tag
> bpf_fmodret_retval:-EINVAL,-EFAULT. If a prog returns one of them or
> zero, we propagate, if smth else, we return the first one listed in
> the tag or so? Then no further change like in this patch will break
> any progs. (In most cases policy doesn't care which error to return,
> so we can advise all the progs which want to just inject any error to
> return -EPERM, which will be either propagated or transformed to smth
> acceptable.)

Like the verifier would patch R0 on exit with acceptable errnos?
Are you trying to make user space job easier at the expense of the
kernel? I think bpf prog should pick valid errno. Sanitizing by kernel
doesn't feel right.

I guess your bigger point that this patch 18 could be harmful.
I'll do some testing with/without and might drop it.

