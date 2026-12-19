Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698913;
	b=4T/2qq9dayl0CAu+gQjiFKMDuhfRZaV3CN7DE1zsRuqyZS2t/eAqEJVn8EAxYfyKERBb
	 W2YLn0DgdxRsuuvyQQix/zbgynMwYQaAs9DZZhoZrZYWJaOwYhddNi4Nz5e0qcYkhmXxL
	 QebRldPqbtao4g3Q7Hy7dD0Q6rrFF/rv3qjzXuS2LMHkwVCng543Cl3Iz1WVc/Vx/3DHK
	 LqI0vXw81d4dAR2IPOeuArOojnzQI44DbanrcX+xX+HnRvA+fRYX2NTpFxmGtif7LaLWJ
	 5+dpt6wk6/j2vjr0fL5J+BcC/255FE6MiA7Ob26qitfRNVYEObcqUcD0yunx2YG9TUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YN0DC05trBNstezXtB6imTdbPrdbUQM6659aT8rsNT4=;
	b=YOjIk7XgbN+DR0BW0xeK4FUrNvxIjGBMoDLNvLrBYdBFtea5x0hZX1yf3pu7Grqv1Vm9
	 6vl38xS6BCiSQXyF/rYasy24RXrOCUqYYBjSNfA7sTN8dKJvgkbJzzp+QI9gzj0zB53nJ
	 O91rRWbeciv54/2jWpMddlnO6r0+/mde6xYdZV9LO/zruqFAEBOEmqi32eFR1lnVIvrx3
	 dJoWd9hbkM4f3bBvs5wRUNtXmwQQ4af4uS3L9nHucFwnRhTOpBENeufS/q7b2mLhdb0V3
	 Dzz7LZyqq/tV11jcqeu6Ppk1fZ9/qLfYIBwDSVpizZMB7beUqjVlXOBvz+m7VSpnLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTPQT9oC;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD99C606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD99C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTPQT9oC
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso946372137.3
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698912; x=1798303712; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YN0DC05trBNstezXtB6imTdbPrdbUQM6659aT8rsNT4=;
        b=pTPQT9oCsYun8zQ0CGOaNpJ0NKaJSO8dvBHEDbJ5P0uM3Mn96wEy6DTS03OaC/5lAr
         +JRLCZAezKYkC19+vdPKRbC7fyTnLbCVttli6MA6LJk0XAaiOCBKajPSTmk90j4SgQOn
         mNHai0iFMczo9xvTzje1+9JABcTjADRUf7p5EB7qagNTgXUsYGUNTEwo549jCh/MxS2g
         y8NibCJ2Ji6j7svIUa4DfTQWzPXg/hqNkve95I0zt4M08Wg1ZPOTcZa0aXOe6cK06OFD
         SQeeGAh8rLIczAu+p1aP3ikmthdi2u5AAsKR1GFJZD3wwNyhScb7m6Uh9GNdpyZ7/2Tk
         LY8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698912; x=1798303712;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YN0DC05trBNstezXtB6imTdbPrdbUQM6659aT8rsNT4=;
        b=TLWdZN8R0wkr1Y1bsynJjRY+e5RFPRc4C17TuSuaycj/OXjXGvD6SIvBSoa4eyxTfn
         JjbHseKiN1jrh30aH/SbzzGHPkbg5k0OhfVP9xTaTVepH1ixkPfkQKp4nN6VJA65kIJw
         EG0uOGAOWZzT92oN5ZZJxavuWnunBNmnfgmlV7hax6P6Qr+/HuU/fjQ5l1GzHvC5/QBl
         0hzVaZNlR1etPXSNWt9Shwq4Z7jMh0jBIxw4m//wDYuW/KNTzdqCjTp5VaTkZEroDK8F
         V2cBluT38xbXi+C0Tgl8TJDh+QgXB/oDtzbqr6DWZJHjONlTxN2POnk6xedtJamK+YXA
         Foqg==
X-Forwarded-Encrypted: i=1; AL+hErFCVATIYHPQHiZJRoGQM+Ix0hMZx+6VDwTjKwHd8poNerdrHbAGSstZLNr5tivChH2o+6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVNqczXOfLkG/jTRWEtK9n0Mw4iwCvVQ6qslNmPMbYL27uw/OU
	CfwVZt4oKE8GTgDfzJ6ZD+k8sDRVzhVqsCxuF35RmH1ShbKLo6C5vscf
X-Gm-Gg: AZFdTZc2uxUVQlVixXIJdWgWruqQVTgiYwRvv2vfWfn2ONkEG696CuDnJo2KtC5w8IX
	94BPN7BJV032/YYH9zHYcoxunhi6BJbz+OiAfktpsSrLA8ESzlj1usW40H7kEZLjmtkQ+dLO01C
	TDTVyBhTPk/ybHp+A/Bcs7n5mdNqX+ko7q9n6/Gdf4Ls0LPWYmSh3EiJ6zYjs5ll8nQQNG8r0fV
	9ND23XqDm4PBdst8EtV6LO1YTPg9/NPKW3X3ZHqxNRfKV8M0H3LZQCPw38CxfMCvYQ81H+32Bqg
	/yR/youTLnI0vlZ0Qz/A4Wvj24BJcY5oOiZl8Q/j10Ryc72vB8w2gguZqHahIxSLhalDTivpBTY
	rJRaCYz+fnu3AgbHlBPWge6b/GOyME8UnmSSi5UWyCAYVeb2eOpjdT1JeznBHousGkiuJ/lH4/5
	jAwc4rMsMlzqH+CE4HnVuTdjmC4oX/JlwdiQLrlTAF/gpCxPEglUOdx6/VooAv1rl/YqzCw8qfk
	5haRSVVSXNB7y4qsR4br5HfahwqONCipm3aG5xJ28MoLu3Bx5JsNWWQXLUz1iZ52wCacNJ4u01v
	oEzgjJU6J5QEufVqwFI1LYWHzFSW5A0N1en4KeBhvUb05mSkCQpOtnei/lj9N+ntzsZDBMA8K0X
	0jPoB7iy2O4x1WBjh4nBJjMEBSXXj2TdJ9ludPid0KiAciE/if9ezDbY=
X-Received: by 2002:a05:6102:508e:b0:7dd:7711:6fe5 with SMTP id ada2fe7eead31-7dd908918d6mr598445137.15.1797698911466;
        Sat, 19 Dec 2026 08:48:31 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35924796csm520420241.7.2026.12.19.08.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:48:30 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 08:48:28 -0800
Message-Id: <DNOV2TGNDLTZ.P90G17DXMJYW@gmail.com>
Cc: "Jakub Kicinski" <kuba@kernel.org>, "Jesper Dangaard Brouer"
 <hawk@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "Mykola Lysenko" <mykolal@meta.com>, "Willem
 de Bruijn" <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP
 attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?=
 <toke@kernel.org>, <bpf@vger.kernel.org>
In-Reply-To: <b88ca22b-d534-4f49-98f8-5b4c8018b926@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org> <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org> <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net> <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org> <b88ca22b-d534-4f49-98f8-5b4c8018b926@blackwall.org>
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

On Sat, Dec 19, 2026 at 12:07 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> Well, there are a few more, but from my pov most important would be security -
>> if XDP_PASS can mean either "deliver to the stack" or "run the next program", the program
>> loses control over what happens to the packets it passes. Today XDP_PASS is final and
>> guarantees that the packet reaches the stack. If it continued then any program attached
>> after an ACL or DDoS filter can drop/redirect/modify the same packet. With explicit
>
> err, here I meant the packets the filter would let through could be
> dropped/redirected/modified unexpectedly, of course. A simple example - ACL that
> only lets ssh pass could lock out people because of later programs

All I'm saying it's not black and white.

Consistency is a good thing, but

enum tcx_action_base {
        TCX_NEXT        = -1,
        TCX_PASS        = 0,
        TCX_DROP        = 2,
        TCX_REDIRECT    = 7,
};

matches

enum netkit_action {
        NETKIT_NEXT     = -1,
        NETKIT_PASS     = 0,
        NETKIT_DROP     = 2,
        NETKIT_REDIRECT = 7,
};

yet you're proposing

enum xdp_action {
	XDP_ABORTED = 0,
	XDP_DROP,
        XDP_PASS,
        XDP_TX,
        XDP_REDIRECT,
+       XDP_NEXT,
 };

even if you make XDP_NEXT = -1
it still won't match tcx/netkit XDP_PASS == 2
which is TCX_DROP == 2.

I looked at what existing XDP chainers do. It's not only libxdp.

  chainer           mechanism  order       next prog runs on
  ----------------  ---------  ----------  -----------------------
  libxdp            freplace   priority    XDP_PASS (configurable)
  bpfman            freplace   priority    XDP_PASS (configurable)
  Meta XDP chainer  freplace   fixed slot  XDP_PASS (*)
  katran xdp_root   tail call  fixed slot  explicit tail call
  L3AF              tail call  list        explicit tail call
  this series       mprog      list        XDP_NEXT

The tail call ones match your model. XDP_PASS is final and every prog
has to know that it's in a chain. katran's xdpdump and L3AF's
ratelimiter both end with the equivalent of:

  bpf_tail_call(ctx, &progs, next);
  return XDP_PASS;

That's an open coded XDP_NEXT. katran's balancer doesn't do that,
so under xdp_root [1] it has to be last.

The freplace ones [2][3] continue on XDP_PASS and stop on anything
else. Progs don't need to know about the chain. To them XDP_PASS
means "not my packet", not "must reach the stack".

The security argument cuts both ways. With v3:

  attach firewall via netlink   legacy slot, runs last
  attach katran as a link       returns XDP_PASS for non-VIP traffic

Both attaches succeed and the firewall silently stops seeing traffic
to the host. That's worse than a later prog dropping ssh that an ACL
allowed. People will notice the lockout. They won't notice the bypass.

As for consistency with tcx: TCX_NEXT == TC_ACT_UNSPEC, which already
meant "continue" in cls_bpf. tcx kept the existing convention, and
the same prog works with both. XDP_NEXT is new. Via netlink, BPF_XDP
link or on an older kernel it's an invalid action and drops the packet.
So every prog will need two builds or a load time knob.

(*) It's not open source. I'm inferring this from katran, which is
built as freplace for the chainer and returns plain XDP_PASS for
packets it doesn't handle. Meta folks, pls correct me.

[1] https://github.com/facebookincubator/katran/blob/main/katran/lib/bpf/xdp_root.c
[2] https://github.com/xdp-project/xdp-tools/blob/main/lib/libxdp/xdp-dispatcher.c.in
[3] https://lpc.events/event/17/contributions/1586/

