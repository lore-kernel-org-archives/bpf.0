Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=fvU/JgMLJW8dDmuT2TyGRlII2vmHi4Dq9M821RzkSf6rf6BugDctTl6S7T56vG1e0mzw
	 I3rlGHFJbftzCjmKf21r+kvU78TJoa5nGTliaiu2JavkqIzOV+hH8jIqfB6dPvd8XQkwJ
	 xLshs1JD+F9HOlnIjuQSP/41VnSlXrVGbuOevRGrUi/TYykUGrKwpM88q/ub/z8jqIHdn
	 Zz5cb92FrUBpqFGWQCN4H9mVOEfEgmg4JqrnfzpnbemHHzjl/SeTlqUmJOrzLHbKUNe3z
	 bmCj3RXAK/8nOCCy513rP4SIlYKUyiHwZlXhs+af4PHj6mVhUwW6pFDfLL07geGuIvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=BqxKIJOK8ONw7707Du22rFTpwMlTvknah2ekNq/HZtB7xwKKnthj1T6yAIQWcgbSKRG4
	 rImHShOO+7YHooE4/KfQmFdcdi8V88WwfuUncz8p/7i0wBHh0wf6Z348j+EyR+576MaT3
	 JDVIFJRWjhI+zDlPdRnOf+IRx/DEWWDl4x8tGmuRL9WX3mvfF+MOxqDcrAWjc7ihmqqXn
	 72FdjI6q8wE1eR40Ao4GvccKojW0ztbUjOuHF3diUAPXtn2m7+Pouj6EDll64GV7fZB/T
	 //aYSpx2k457UKaqOQq+aKZXaeeQK4OBxCSdsC2ukmU2cdPZxgJtVKFYKU836vOR7yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C65B606A330
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C65B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so7264075e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=M3GnYWf5q2/UzWthfv0AqzPt1kB2VJ9Dfg+xbO55QwjJLgUDG9Q92iz7yt05CZx57C
         MngSyW1SfhBrLjPcLciCoVameXKIIP7Z7ElKSQrcVVzJoMG/9X33gxdul+XBu7Gg4TAH
         on2uUC2FqqbQ5lre8IzesCBV+ahWwi36b8jpSFN7KAtdmEKozfwn7eE1gct4kSy988e9
         RjPdY+b6IFp4+kzHGMrHmLTRWq+9uAmOz8kA7eZ+oArAjQZkbtIhfsBkaQKxRdUffKs9
         z5Td2d+OJh0lF6gnOk0QMF6h40I28Cu7exw1TLeNh0kJPs+zamvkCprgqvDgZxjhGAOk
         20dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=okXu56vHB+dX8tfsnjT4nGrmmonxXwV+q1zfgrbyTMI=;
        b=QTgm7+Wp0fkf+XEbieF7015dxBJHmJRIPmgt8+5HqOtLfFsT1T3Ci8RMFS7uP8imB9
         yzjympZu6skG5xHst3hAFaZS2ZjdKinrZG8Hz1qKgig3oey1Jbvlu9ighH1FAip+YVu/
         6I20RO2CClLnll8HtXHRxOPD67zam3v1i6haRYUN6F+J0ukX1LFZ2pdY2p93R38f6vsl
         TNyWZsA1h/56v9m+r4SVdu8NVl4ktItJaQEx299Ivkl5N8lUSYzeI5278RHsFEaa1zL2
         x6PaAVPms2Vo4zdSmYVmq/fwQgOLXUOnuBVRu/ubUYIu7+L6WyDE/EV+MoyOY1p87eMp
         Dt2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=scS1LXpIVvkRf2J1OrLz7Ita5zuLHSi5c/iiFdfyUNCfCykD0xd1i3f4H/dWdYihS4
         mgSr1BfsBnYpKyJkW8nBhXWMMdh9nl0AL0ey7/OURBUDFto/cO2rGXksr7dnDS6hhIpn
         b9eq8Mp9nnqlYRoRA3eH/5hNDKeNEg7YC7zMTud2JhteGHGnF9ZMThbbQ/NvJLG9ltId
         g0wN2DEf2Yl9iLsnQDrKdMNoxyopi5un2Q47zRozbGVDwM/OMUNmOGovW1ae7Iup41BJ
         smIYX4Hcx1qJ3k6GXaaM7XJJo/TJ3JIP8Iicm27CT20mWoOpQSRgy5Pbp+RyjC8q3D6c
         WfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=o8BmlBjAfTJj0bN+l5hA1TdwOR2wcLholMT5yt9MlC3IHpr6V8FlDmSKwCwfdfAjGw
         zA3VTqYnzhuXUY7B9ZyZ+hLKo59aj82IuTzLj9Tw7Su+7BZUesfDdwm365yCma5icleR
         myQ9De6NPk9Ud+HtMVXeOrkyivFIqhFcVZXH47W8tHLYiTf6Q1LAMUesfk+OH8nnOpdB
         eloizIyWOzi1xWnyOHTI+r+SoRf0A5KjDvc5pwfYDNEzLVwUoXFpZKUKjTDlC2ieTn9j
         3tBcCrpNmAtBZ8xw378IxF2uqUSMfSWCjLOF/PN9LzUYb6m2Qa+R30TpkPCNF7vuMwmY
         VIUA==
X-Forwarded-Encrypted: i=1; AL+hErFZ+hF0UrzZ502mNLgDzJ1BCws3xVcjCQ7T1q6ujooe5f7flFyah7MnKNm1ePrSCjKXXVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/oInWKx0wTRsiczMbYCd2aBVJ10GHyMQYX+Z/kEDCejj2m6sL
	BduLdGGTYzplZc3DPTnW463H5EDXNH4/cCl/btQQn8fWwd8i6POXN1lorHBLYy3nQjSAqmxGWmz
	zZstnqQ0bkUKVfSWkoEZVlmnYp0qh7GM=
X-Gm-Gg: AZFdTZeEnKGx829FVGV50I9zzhTXUoWERHRzIcfPDz6/8G9o9dS2oiczOkgV3I4gnUy
	oiItZt3FRDIkzaz/mOs+K1rBv4DpiIGUvz8mq5psGYqKBx5ZNdAib5X4+pQs8UYTLb9n6v2iAVx
	7vTyhOoGS3bwQgjLS0AwO70GsX1ow68+pz0PumgORsJCd6a6SACNm1tf7BpPal55B8ig3Tq4qx4
	s3FX7s83cu9WAkTInnbXZy3iShIGMC9/FKpRMbjHrm4P/frSkI7llmoTZitugLyYht7C3R6KrZK
	F+uVjwgHS5rdAVjyra00Cs+COBF5E6uK2BI3N/hWqOVCYSVybb6OskQDAZ0QD2rHSoSN6ADJXGs
	83Ybzf+eSVTxfSknTZsXdqiIpiLgZ2WE0DdXRLsV//KLU0i3xqm+Ey2bOHMzEvK22/K6RNlWxLJ
	twTMVbEepmH4wZ97RUzVi9Apd+/yM8s2P5rfNEYMxWcxEr8TXSYsIdgNNqzaVa
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!
