Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796567351;
	b=JZIWKEf5V+thedn1e08PiKNJ1LO2e98wnGguIpKI1Nxmeeu3FbZ9CIyALL98KlEp92dp
	 FSFWZRCcxUqrKkw3+MUBMR6wk+xuqMWwTFPgibv3ebg4sBrSX0PsYn3OpqkaHMF40FV/Z
	 xIgcFW9624sCFeVGDD3A8/wFFI5VQdrbP0+Q9XLKloUP4fCNjJT5eQ2iu9CHaEPAaZ3ys
	 2B1P1jKbida09WocG6hMN3v9E2upQ97rqqkf6ouC8DDy7lK+rF1kQygpyyIrUq5PRvJeV
	 n/VOzw//BG2sM6pKi9Fv9E8jva2FP+Y35bxOFIDkeg3rAtWuVavLpZC3ZJTtnm+DkqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
	b=eyOFNHMmsleDrBaZp6GAKNAiNeLflsovPpeS++JYzyOsqpLtVweS2qIEq78UbaNkDK8d
	 tJzwjumS58l3446gu3AU8sQ2ZJ3odWspHKaLYAMTrBYh0wexkbonnygTDJl4dY4qG1bDW
	 lJ0aHYdKEwkKS6pWGB8zAkW1H3771pVIItNyv0umhF/IPZXsMu1osv2oyDCP4l6sTa2g+
	 P/7E2OgUlghjPIRSNw6Cx/8TZuYVFDmzCGS2LmSLN3Z7LM5/ikrdO6cfTmwHq8dh5kNvx
	 LP0wo+an+420nU7CvJ0aIsspABYAhTJus1121llz3HowKBdhQi16PzVtJHn/AW33zHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEEF606A322
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 14:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f046b0adc0so16549875ad.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 06:29:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567350; cv=none;
        d=google.com; s=arc-20260327;
        b=ZgxVFHm2VvUUsbkFh7I3xY0ivFoaDRkO0nMGKY+/RulYkx6AuamjdsXRbyy4cuMNwx
         y/uUCZCN7Yy7FURwOXjodvqBgmQo030Yy2u4oEVAEueg1mleqBzEa//4c6zX7XOdP6Fg
         HMpi2Vi+Dwisp5WWl+oymK5BQzTRgEY5/wcFh7/7WHJXBrzJkunqB1hTxmlNMksrm6gu
         kO2Sk0JEpynIXGqbxKFxXRHyfxU4feOovtBN7qaEMtUHYGuua11vlcmGGlK2kcfKs3AQ
         nNEGTOpUIXbGTHatRW4XAuXDU3LgwxfRvTevooqnIYTrglJAo760JwzJK0dHlNlNZ3NZ
         6exA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        fh=JDAOHknY0k7oel6UFOL5Y7LOjobB07m71KBXtU4UIc8=;
        b=MgmTFaA5FO9OuJpeXLu+sO7BX1c3qepkg4cvdZbMxVg2lJq7R/Cat4qHx2d5nnFHLc
         WM0rLJkj0oJAMUWXaHqEA9Z4ucZl5r/oQzzsxzbKm3XDqJOp0hPpRWAX7x55jZis94/5
         isyqbo1lKWRs4pJp/vnLHSB9gw/2mo5O4dtLJD4zgoG4Wt3CDO+q+m17Tn9lcpKs8X1B
         +n6Mb1AFyp7wYd9LXupwif+Rf1kiEU7DgFE8qYx4UmdJhVt/0g60Tp3+y4yg/dWxhdVt
         H9nr00TmWiR3Kpry6s3ouWXuwZKA37FRApxxCKclTst8k2CQuS6hRdjyi4SJmI0EcdXQ
         Xutg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796567350; x=1797172150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=BofJRfem2gw50pghIORXAANQoFyYcgnwUtROmV0IFF5dn673lN9MSne8dyGdhdXAUH
         r3RTYBHnC2N0nlq34XDklJhTCOY6ub3E0ft1QWwnDWal8mCTD4Qg9F1Uo2Z22mkhZNts
         KI3RuzwXSZYbkuMhTLWXufIIdznEm8xdxb1Yj04laYxQv+Ydpxc7j+BWNUzWH9JbCqKI
         3kWKo+KHmuDpKw9PCiInYWqX2YqjcDvGm7MuYaHZCrhWFm6Np/6aHQDWyOkrnQm9uKMX
         ZtWo+P5IwadxSb8jehLEkIthLqfOtI1gNxw0GGhTIhpb81xcH0F+2NFseqZmxOES3i5o
         7fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567350; x=1797172150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=FUOfGRKtOpv20nkTIFIdqueaIqxiNDFsU7KjHz10egOgRmQ4e9pD3jgz8PvqH4ec0w
         s6GxVuaNlNQA0/HHGKRqx7hL7yZumvuOSIJVrxtsAuNEnxK1wk2Lf31njU8uSwhxbjGD
         QPFpqso5v6+yRZ3arQQ0PDf9VgEf+oqCSoMyiPt3gpnwk+hclNWonwuD5PesUvy6eHw/
         e3QHeyhz51ZVhtzp1xpeXiGYVlhlxyjJf3+xBIPxSI2HX+j474I1OJd6uh1YezTJo3tS
         bLJK4p0LmpViXBFEE52rQH9NZyxNImOVfFAepIGXLhrS65DDdDRtdDclIocagOm0E7/X
         JKKA==
X-Forwarded-Encrypted: i=1; AL+hErF1GpVsD1Um2TMAHGUGkWs7ur2yIRCaZzZp1paz9vSYULfhrTR3shBVVNV35RAQyBN1jdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeowoJtKYj9Myyya2yPJNk7E8ckvrWDIiJbQdgYLivylFGjdvF
	SjLr9wJJ338hZzrPOSxZ9NR3/u9NRhV8U3TyfiyMAYC9OjZG+7f0kfRXyBr3tQdrJZPRl/MFsag
	yI9vfnUPA7ED/nUbNzmzl8RrySV9yH6skzkKqMQ+r
X-Gm-Gg: AZFdTZemG/mk4NXamke6m5cTidzjGv/eRNkQgCEHm6DD/ex+Nmfio6U5W4vQYCC/zzU
	2oilniUax96fR4p2xwbyDNVAJhSG0jJSLfTKSIdrG/IdFuqV6IKQ8QnzLKx2LOjrOCSTlJ5s3Ac
	Yc14CoQClEVJRHKGdgWmDKU2mGVivKs6C4Ph1KzGoMlZezvEWmuhZWIBa4LG6dVx25FZjkRnqS6
	qLpIkv610BOqzxc4MeKs/D57RLT+Ie7u0wkZBR5JIcLiBR+zd1E1pRVuK1VmJWi1hNoAMKmfwQI
	YL65XPH+FqdicEQInwcRpOG4RiyVJ+MGpzNPToRqS+XKcho0L0Kv4cRvYOiPCwQgTtTzbvrN140
	EwGCHhVkrx4ACAH1JTjtCOys+UNQsLOZyHEyJSwklOXY76b1F0ZZi6nPXglTjXxe28Mxu6w==
X-Received: by 2002:a17:902:ce10:b0:2df:9556:6848 with SMTP id
 d9443c01a7336-2f1ba008766mr68037535ad.4.1796567349843; Sun, 06 Dec 2026
 06:29:09 -0800 (PST)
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
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com> <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
In-Reply-To: <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 6 Dec 2026 09:28:57 -0500
X-Gm-Features: Aa3M54qeG4eAikzVRsXHz-1MfHY0BtZPOHIZ91KlLXtOkBgiy2JtONfcz35I5f0
Message-ID: <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	luca.boccassi@gmail.com, andrii@kernel.org, bpf@vger.kernel.org, 
	casey@schaufler-ca.com, daniel@iogearbox.net, eddyz87@gmail.com, 
	gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> =
wrote:
> > > What has been changed then ?  Any context ?
>
> What I objected to last year was that
>
> a) only having lsm support wasn't good enough. We also needed to be able
>    to turn this off completely without it.
> b) fds cannot magically disappear or the fd list cut short as this
>    messes up the order. With -EBADF in the slot, an opt-in and a flag
>    the order is fine and it's transparent.
>
> > bpf lsm can do a part of this filtering already:
> >
> >   hook                 runs in  socket types      limit
> >   -------------------  -------  ----------------  ---------------------=
---
> >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the sk=
b
> >   file_receive         recvmsg  all               final fput() in recei=
ver
> >
> > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > unix_stream_sendmsg() has no such hook.
>
> We woulde us it in at a bunch of cases. Two immediate ones that we
> already tried writing:
>
> (1) System services that have to accept fds from unprivileged peers
>     but must never end up holding certain types of files. FUSE files are
>     an obvious example but there's an a lot more.
>
>     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
>     Filtering in recvmsg() doesn't help either because by then the
>     receiver may hold the last reference and has to put it.
>
> (2) Request filtering. A service is sent sockets or pidfds with xattrs
>     set on them and wants to reject the ones for requests it doesn't
>     want to handle based on those xattrs (they can be read locklessly).
>
> sk_filter() is a good place:
>
> * we're in the sender's context
> * we know the receiver
> * the files haven't been queued yet
>
> The crucial part for is that a file we reject is dropped right there and
> never makes it to the receiver otherwise the receiver will be
> responsible for cleaning it up which can be abused for a targeted DOS.
>
> So file_receive() doesn't work for this. socket_sock_rcv_skb throws out
> the whole skb so it doesn't work either. We need to be able to filter
> for fds we expect and want.
>
> The receive side has most of the pieces already since we did a lot of
> work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that an
> LSM denies in recvmsg() keeps its slot and gets the errno instead of
> truncating the array naturally preserving the order and thus allowing
> very targeted drops while leaving the array itself alone.
>
> So what we need is:
>
> * a per-file verdict in sendmsg() for all socket types, after
>   unix_scm_to_skb() and before scm_stat_add():
>   - unix_dgram_sendmsg() next to sk_filter()
>   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fds
>
> * the file needs to be dropped right in sendmsg(). It can never show up
>   in the receive queue, the inflight accounting of the gc graph
>
> * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
>   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC as
>   that will result in an abort in userspace.
>
> * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them a
>   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
>
> Given that last time there was opposition to the idea of letting lsms
> modify data there's no need to pursue an lsm implementation.

While removing a portion of the data passed, e.g. dropping a passed
file descriptor, isn't something we want to support in the LSM layer,
but reassigning a file descriptor to a null/dummy/EBADF/etc. file
based on a security configuration is reasonable for a LSM and
something at least two of the LSMs do today; albeit not quite as
needed/described above, but I see no reason why that couldn't be
added.

--=20
paul-moore.com
