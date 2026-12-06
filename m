Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554117;
	b=4vWKbr6/Ze3ZcRwhL9VUjwUvbeL9JXv151qov6+r437pfrGVKMhPpmJHqgRInwurb6pw
	 n4/K6eWs43RVLvAkG/q05RUun2HJzT2jLlKh56wCo80SXeaV2l0CQe9Ec4MSClWsdCLFZ
	 rt+qxGJqng02jSW0LS4Sptd5gITZ2LPNTtJLswq/kLH8+AhWziyCrzts88acyUzHXyfj2
	 qpctV65v9e2EK1+HqqYQWXT9jZ81rhu90ObiJgBqQqxtpBc3tlYPBzuh0gBR1eUEViamx
	 jGpCUxctHn8u1325TzZ+dBlK9BICHzzGZYONThEgB9CX0fAM4t1gJyVb856HMk6CFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554117;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
	b=lme6zeSJtVuEF3qD9SRtFwAu6wE5YYQg4WItIi4cSskSxPYPicTz4wJvyc9b1CX0Y5C7
	 E0GQuyeMHv1D5BdvvnEYbSQVeRI+blrKIMpp5/YLtKXbWEWRa4oOm/IoJKBJ+t3JbKKrz
	 0uuSn25Oyl74byl16T5pd5S8uI4UMNzyEbOrX3yVSw4C5PGQgVI1UtSsSZRoI+08DJX2h
	 /S/MIDuzqj7Ahw69Pd5AteDyUEK5hgDcBcVekIPCMtMtI/eFi/PuoQNHvzp/++HqeeSiP
	 XpZshvJdvkd2+XDmA0DXvKwWQwV7kvpCmY3qkYrTd82RfaYrt2Y2ysGHhk6IxwI0n1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ubuntu.com;
	spf=pass smtp.mailfrom=fe-bounces.ubuntu.com;
	dkim=pass header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b=Vduc3ggi;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=TmTsUSw+;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D047606A322
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 10:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D047606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ubuntu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b=Vduc3ggi;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=TmTsUSw+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ubuntu.com;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: Subject: Message-ID:
 Date: From: In-Reply-To: References: MIME-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-953a8a3ca9; t=1796554111;
 bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
 b=Vduc3ggileHxbZ949QZvqMoOmMnRqtnDcmFSEht5yI4rIeIxi8r49Yw0w6D7wQBT49EmYYaZV
 HzXdszCuHw8z8joiO4MBLRoA8An05TsQ0DMcFw0jfWd18ejaXeGwwK/qYHIpuUmops75wzIqwW9
 NCRjWbUZV+hwxCr/l8QdmFowTntC6eCfjBAXEQmHCXNP7Qyg37Ntu9UPGRk5seZWpfN+O5ERZI2
 /cTvI7fkjAxoN/L7eTVzybsTp3tnWYj0Ap4qf5/T7f6YCJQHT9trjnKARjKS1b4cOmqOtFcnkp8
 8bcoio6hT0YFAZsZPiEzgRLFWlJ6K6l65wc3jExJa10w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: Subject: Message-ID:
 Date: From: In-Reply-To: References: MIME-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796554111;
 bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
 b=TmTsUSw+pXqU2I6CagD22O1Yvg9Kc2wuuHqSMsQq+H5M3MwhQ7XZk2HpvGQlFHUM84/peJgrN
 yXPM2vi2GOV5DvR2XYbFcwuYP/wNvgTjajqvjHO/h7I7I55W9YfSR2wUF4b81cOhKIEWn+b2+sA
 ddyNAZeubzXKYzTkEojIOBE=
CFBL-Feedback-ID: 6b153d7b065c8291bf2898a1:229022aa6ec394b69cb98a9e2791c8d0
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b153d7b065c8291bf2898a1
X-Forward-Email-Sender: rfc822; r41k0u@ubuntu.com, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.48
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4b28d7c729fso1896703b6e.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 02:48:26 -0800 (PST)
X-Gm-Message-State: APuU4Z+YVvjD0M+/p3LDIB5eC2ddtduHXNLr9hP9/C6uiGn4QV8H6vPg
	xPPECZoMcYQAJv+sa0ouzIRSO2qrEqTzQ94NgDr0KTz8edWougXLZP/OpjD5dnhEakzftuHgAZx
	wPLplXXriOZZbUC7HccjM8887QnoWT90=
X-Received: by 2002:a05:6808:178f:b0:571:7119:5855 with SMTP id
 5614622812f47-57f208af8f3mr6488257b6e.52.1796554105442; Sun, 06 Dec 2026
 02:48:25 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axPUDKyHAFXUXdp_@x1c> <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
In-Reply-To: <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Date: Sun, 6 Dec 2026 16:18:14 +0530
X-Gmail-Original-Message-ID: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
X-Gm-Features: Aa3M54qTNg5jPwb6iRuNbEWlwUF-aQy-wk-Mud9JBRhe9fTL_MQMloTQ5GcUmO0
Message-ID: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, varunrmallya@gmail.com, kc@kcsrk.info, 
	ngs@cse.iitm.ac.in, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, memxor@gmail.com, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, yes. The attached files are not patches, they are the bug
reproducers. The patches have been sent as replies to the first mail.
Lore link: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/T/#m9d34e66b851=
bfcdc1510bd57f054b404089fd516

On Sat, Dec 5, 2026 at 11:12=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Sat Dec 5, 2026 at 9:06 AM UTC, Pragyansh Chaturvedi wrote:
> >
> > [sources attached]
>
> this is not the way to submit patches to the mailing list.
>
> pw-bot: cr
>
