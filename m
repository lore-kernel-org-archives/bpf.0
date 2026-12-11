Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=wOL1PwkNb+aOqp8cJ6A3f7B22A+W9cS4OMnV/fjMlMrI8T5ux1rfChv3IFxFl2Px+L6S
	 9e8DWtv3vueVUmhPVQD8LstN168WdmnqbXf99NhaWREpiuCmaIMTLg7KYprjOBeo0M/qB
	 j6yHNZ7qzO3WJhwLNAnNhIEPgtjDjtiMSYN84+gI+M1gRN18B6zlAIYclEImH/wUZ5ODA
	 2epp+lXwUvX2FhiZLwqZGxGLqOwJ/PK08Uq70vcPeiNXjsks81brlhRAok1bdGvvug1uD
	 O4oNXGIaNczUubgbENVmEzgADjfrrfAQtwRxi/SL/P96F01l9CJdRQwAMggt8LuqBwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=n2mqhXtfYQYpf6qx0nsP/QmzFposrbZdP4dCyxeGX1mfM0oRSVIZpJhfaFlPKXBdCO/7
	 6dlZCOi9O2n7qhWNJIeCys/+p5VsQ8LvWWCcVQhuzSBdA3KKRS/L9EsvpGeIV3lgzcws1
	 NajAn7SK4V57ZRoZEDAQChWykTiqi/HZN0fovJNLcwUxBw/zyGlxyRDfOxt4PbSlKwb9v
	 1A2RbqNwRX8KScOUDciIp0bRCtw7b2HMgA0d8elQ85adArCN8th05rpcAHs0BjXf3DZTA
	 TbHRtum4rqU1udTobNHwTL/u+oMHU6mX8xTpYNFpnwQGevDuzI+Lai7GuFNncMHpIew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB062606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB062606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55725f83eeso172774666b.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=PD6cfjr+XlHyuOzCv1oVyKZny50/P1qtHzhr8wwwm70C7gxMwwH1ESdc6KJ5sG3s6s
         h9IgHWSVSEvBPYdlh1tOCSr8fiYnnsGf/PEMZxl8INkSCsma0WOxiSfckPwPQv/CidNM
         ahc+SPzOZhzRIICu+KQRbGiAqpeM0S4fqoYJHcG8HRa0VPJRY9b++Z9bdAnxvsGLllNj
         bE7AIn2fHkyKMruH0wEDD6eQQ0PhWcBaXtzKRqqCXikRfU5UH0iq96LzftJfyj7MtVj5
         C5AJm1snautYizsrVsPyU1VRcmqWlU3CIlxCJN2To3ozEX1ME12ycHgS1bwuKFSBUuf2
         qtYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=nPkyP2K8JXRkx9vQoJBb2h8Yd7ySRlcrlSQyNsgACg0=;
        b=JvI3781f4duZdYZmOSJX4CcypONgHX2XzLDkj1IVlq86meLbWghJd/x/MPoKzP2ymB
         a0NPbXfvvglJleqto/lKACZPuT0aVkYRPHgsWGdZej6ezmGwAfif9sTE4bKs/CAlmm7p
         NOckyVL+PnyV/rnvX0OQupSdfk60xdg1P/9eTBe+xKYVdrxa6pVI9tj7mX/dyT9yGUvD
         /G53OsIPlqCR0GQtER2vQIpO+8mUyMnVE4cRwuYkMi0LwbDAmB6QuK2d42hzI6h+sU6W
         ceLRqfb0QH/1p777qBr+3hlnfwdzyvTvIXKZFfmqbZWIN8vbcMcUnNOcqmiItCNsdZT5
         CGXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=TgajDRKlwnUbCFSWsbY5cbJFMsz9ZX9cqYaQQyh3hU7UXN/RbnelAiH8YK0B7D77pr
         kSerex4SHSguD3FxOJdlurR/kN2dABnBPY5AR+c/KkpgWVM3XVcfZ9OPVuPcJ9q0g5M6
         zQFotDqRTWhVemm5e6vIxXG+ld7qbZY31ZmPKEOOCATL92BEdknJGTlhKV/vvC9gZ60b
         b6gy2xf+qsfAeLaR6FbWSTC1PZy9n+vYfKqpUnJvuT0ySdxEc3YrmHfQikE4NfV/qvFn
         fLBbMOdoePQNbXRO4tESIJmfoYm1qmLd1v6a2CTds6WR6zZ629zssmmqE8s/jbNFcFYl
         yhOA==
X-Forwarded-Encrypted: i=1; AL+hErFtwd6FH0fSQFxTjlSV9FBXodUvVARgiSNpiUelPP6SMcqMMBSFKmzOH1qrUVWfholbmbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjRRhgtHoQkQU8slilJJolTesczyA95DFJOv8rI6lqW3nasx2g
	6KFvI5jQmALIdrPQUSNheGVmf4Tnn/KjLN4Dd2oqGMkP8/m40gVi/IWE8AYoFua3z5G1YIXqLw5
	ID+RdMre43NxdAGd0GN4Y+h735YvUVLapQJf2nfIH
X-Gm-Gg: AZFdTZe1XOJ2B5mUzp7KrgZjbXmJwExVE7TWhkqmpOW3nDhv+cwud2/4EU+y3YWo5hm
	HHloc4BP62zveuD9sk14mNcZpfrwNtamyf1lVJLtvbeDKGaNGN+Ek8SbwU010kLv5EXJXNDSHuj
	hlUcYsxnREAjA4p4FPiplel1voOl5BY9Vu90aXqiWIRQB0NZ4uWrHPEnfKjOhWp+zeKVfePL3Ka
	3xiQBV8S7LdLp2rbNZHN+ICbe5WdUeTmEMPUT89Z/pZSTCAqfhIDCfTyDuawrKvzGt/wcdC9n2u
	vvQbM7MzX8jjw72i2isJ0PxO01OeHikYh97bIReg4SPtIgpIe4Jd2PuXxFdqlzlIVGFqJmsMU8h
	t3Eyv4XvWlksdjHNoAnXCTvWKz/hcvYgS+MDO6ngpVX7Rg1eGhE7hc/OKY0L8guXCJnfZXRJio2
	tSnoP/7W093Cf1oJovuyK4F6j5aAAqQRDXcMi+HzRKIDAvosfkgXC2mY5Q/O3lRiIwsWXio5oN5
	mtdPoIWWi07EL+HgbrayH1PqT3EjKQNbg==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
