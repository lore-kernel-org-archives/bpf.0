Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434958;
	b=4ypTFqqMu/5gv6aKn+iY+jJ1A1l0uV2Y54LafPQGOoUHMyQ+SjsXPogYwdKN+OuKFvYG
	 J2mrWGg6bmF/LP8JF66T2M+68QaBLHdL+uRHShRhhO6//R+UskewOlCqB9j7KhlaVOAdE
	 ve2N/u6TO6GllZtxWJGGl6PgAkMVbOqXf7TNB1mq8F7Y62vFmtyJz+tlxa59RriJtzsXo
	 KuHmOz4ol2AQaT/xRL3+SaMxIjYcsZ4hrsRJdAZ3O+iI53wezwnA24y3Qbrrw116jAY1m
	 gvMHkvE9zXST/71H44lCZLM/CwZd7B1WmK/SLe3IKUgfwcPdNnRwQIrUawVcaV7DZ2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
	b=iAVRYa1DwnfY0ROENqtdK2FDe1NUFEahd66Sj2vba9cBIGamghWKAFkYSm0XupKckxUu
	 zAYumRtno47rOYCKvl3fxDBnrZUTqP0wowVxig+qi4sr8FQqRYCbUvqJaHwXskUeBrTBU
	 3gDsg1X0bqY6ATKoL5j8vlg2gZptTcyITh3+tUmduZgN4kFiXQizC/3TmH3ktjhKpnEPC
	 hKxrqHyd+EdcLhmkSUCjcQoOz8jRYMqABV6KVH/vxDRfUWXtYQ1R/btPBElsHDXaB/3q2
	 m1PkTZk58/NHjOri2sXA3ZSOCkMuAnOdr8LNIWYoCI7BAPLLJqfRDxKH/uHs85bAOyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E35606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E35606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55dc111ae86so11352691cf.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796434957; cv=none;
        d=google.com; s=arc-20260327;
        b=sWaqFZ8604KI72atHLr+KCNjFztzRNfFsp+F2XzBGB9c2qObaDO8CTycEtxWxQdLiZ
         c79mWsSlnGxmdiwHX/13+wPSZ4EzSN+G5VBycElS+hdR9a/0IONoUggL+JEEcpw5jdnh
         mwf4Syh6vLLI6Kdfxnoi9aZ+zCWZf/uOA+RfwCStkKNyYwCmQoVnyiQctQbuMTbMUNrN
         +gpmz+Jf6M2yMQ038iBjmZxpQoipsIW6xiDTOLNiuFdjDO4wZ2KOIizOwJuROPlpYlD6
         twLk5rjGttzbtLouIkyR6G4GiE7d1TP4s9KThELJRfPVrxumYbyUvRLTYTyESwI6gv8g
         NmEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        fh=qi3lEnM+eOAuZcLILOuFBa6Chgm2gWAeUkgvsgBUOUw=;
        b=q6gD2HSJZqBC2WLeCuDlywmKHHojkBvtgQIM1gnztij+biJgMX3CGKXYDo1fmjVfbP
         y+ddxaQhN9OTadDfES+4pAa/yiqueFEMDWcL/F5Uhe5Sf3F7W2KbNq6IsFjN6g1e3S+s
         W1/9wRLYiTeBuM1J6/MRLJeLa8TyBbV0GU6e69cs0XMBew59pQSx+FT+fu49mwZV8LcR
         JBJYeJDCaoMcx2tHAZwy6cpc1fDEaFcFrzXiCrLsl8FxN8ah4V6NBDYBniu7YFNV/MjW
         jDU/sHAllsl5RUWxhf8vAeGbk49KU+VrHbICY9XJ6z4KW13uXeobjeViPhlG4zJv+cA5
         Ekbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434957; x=1797039757; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=AeBkIVJ7QItTyaBieOB+I6062IbZtEUXtuoszdNCA4jffpybjelCDktzIoGu8Bczvq
         u0KppDgpgHuso/TnTc7fNqX4OPLXjYiNl6Se6iEdBTYfNik/TsWLxwIG/VoBmIJGWKZm
         7Q/I5erta6A+oo/+VdNO5JcySXV66mFsQES3MZnx33NJSyhJTJ4Ome5oXbgtwshCxeg0
         SQG0RGsv00pFYdCwUNx3bA0HKRxJdNL/O2aUEivnYl4k7neiuPiAHovxQHzjbwrg0t5c
         DkbA+fwxAHRsrwCf5Xmf0kucdWyXzzixAI3jiH4DrD7Jlea98AieL0H+MYVJE+6jeZTi
         E0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434957; x=1797039757;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=F6ZkGoPTQGm8ejISamdtss7JBlupsuRW/eN6baGENwGue6A7ftajmsLJMVOqBoIMVg
         4gOs8c2n+ihcmT3PcKNjqaOJovmEkCLvdGC1tgPnuyz9MdO/2pwgiwq8L3dY3VRxu3WB
         izVXUcdHlfYPA5ziXS4R/N6ahkitXB7XUshlu+oi7sy0YNrpH9o7ITeNZNKrb7WwsKEB
         w+JJla4l0R7VqfEmhbAMgh8mZH6oT3vEkyvDd+gomAawYGeTRSud2Fp5af8/i2WmwJoO
         Zal3FJaDFdR2HLFbjWsrSqRyC3VKH3Omqx2YYs374rdqSJDOg5O0iwVgyA1gEmPOc0gc
         RXxg==
X-Forwarded-Encrypted: i=1; AL+hErHzskobrBYWo6vrN+CyiKYSrszSLlTZEahQQVIbh8dMbKTyYKTDbeiCtRBqbk/9TF1nI3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QlUVY4HnvMQoVNtgkXPXw9A7FM38DZuiD0zordTFp059whYe+
	CVkDjrxItuqwvlJ1QQRTlaA+lrWsrfc4vtPw3q31V9fXtBDgGHFPaaHmdW/1s5dW6fU1KawxeV+
	6k4ov/C2PNguLJ0EXF/xHZKYh57P7sM4=
X-Gm-Gg: AZFdTZeMNfKVe0JDCWZWGOCyZOYJO0Ecrd7Ui9dcQpBIUiUsvYNQnhrc+Mf8eu87BmY
	q+lSC3R7rLm/y2EkMj6Gvdxeo8QmHji4i2Gn0+wgbO21fcUCLp/HglxQzYBQc1ZXtOhZ4ZJRs69
	jzm9q88YzOV9+uYSe2lB48Jxy52nJS8zTDHaSB/x+VJWITx2V21mT082DjlTO3jcwsVc3WyB2hI
	K6WUIoJkL9mUBPUO4OJC/uky4bkeyQcOMx4diKVwPYHhRQ7TW1LH/5YSH+zx24hP4cozHB3Gkkn
	HuK6oojqslIhaZXoV8+lg3v6vxk0MkgIuJZSXIdHANEefnz563Mk7egxGm1eJ+HM5Jx9S8ZYznR
	pJ0hzaQzoctyVu1/YHWDE3+Kp2avQrus/d7lO/gDfUqRRA3RWSs2POlOPA5/qaSGbAxOiXEk=
X-Received: by 2002:a05:622a:2512:b0:536:5ee8:cca9 with SMTP id
 d75a77b69052e-55e3895e0femr67628151cf.12.1796434956652; Fri, 04 Dec 2026
 17:42:36 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com> <axNoQfXHYj0K1nOl@google.com>
In-Reply-To: <axNoQfXHYj0K1nOl@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:42:24 +0000
X-Gm-Features: Aa3M54oTm1QkpgUGI-b90ZDiiAJYirAH1B0gT8C1oOkXCrm1oorDi-hDHk477OY
Message-ID: <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > Hi Kuniyuki,
> > > >
> > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > >
> > > Hmmm ... ??
> > >
> > > I remember Christian and Lennart didn't want the filtering
> > > capability with BPF and rather preferred just a socket option
> > > for all or nothing.
> > >
> > > What has been changed then ?  Any context ?
> >
> > I wasn't part of those talks, but what happened is that AI tools
> > figured out FUSE exists, and our security issue tracker is keeling
> > over :-)
> > So we really need to be able to install sender-side filters to stop
> > certain types of FDs, like FUSE ones, from being sent in the first
> > place...
>
> What's the preferred API ?
>
> e.g. the app wants to preserve fd order, etc.

Given the typical way these protocols are constructed is that an index
of each FD to identify it is passed in some custom format in the
message buffer, which means it's unrealistic the filter could do
something about it, I think the sensible way would be to preserve the
order, and if the Nth FD is dropped, every (eventual) FD past it is
dropped as well, and the FD counter is updated to reflect this? The
in-band index is typically checked against the received FD count, so
this should work out of the box.

E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
are dropped too, while the 1st one still goes through, and the message
has a FD count of 1.

I am not a kernel expert so I do not know whether this would be
expressed in the bpf-lsm program, or in the kernel code itself.

Christian/Lennart does this make sense?
