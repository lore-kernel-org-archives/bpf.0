Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796433968;
	b=AOglko7p5HOh9wpWfFT4n/FQ9RouV3tpbsbx45mjMxbNR+ecPPXwwTV62y/Ha5CDtEQf
	 GvCK+rrJuUReAq/ARw7gK4C9RaBLh4JIN/iwZmzfutAwyk1nBehOlkBbNrl+vavkZnrhE
	 NFN7xoWlnYr3T/kwDLp4BrH/cgoWx38/4R+On3Dd/q21CJlioyyWlWHpCkrRrJ6lcvkdy
	 ++x/JezG/1lAlZINq52ZYaeON3lEG1Lba7Jfe6ZOPjpPWTVGiA32l6oFYlUAqbT63okOs
	 xrgMzUbXYZ+CupPA4sG0dsyOt5Oec6oTIo+2j01BbJlMyFAWHk7LCdBsCP0h4v/vtOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
	b=1Vu/rkRARjHUUiaXSm/gaTK2iT1QfIVv4risxyILFjlttKfqQHspzU39gD8Jqdp7NDSZ
	 UnrXPE9qJn2rx1vd2jtogNVCvNUCJUU/qgDPGPQrYArEe9g9pqn/XkEKe/MCy+p1V2S9M
	 SOQx+wLaQxdddFvcqVJCWmWMT8L1aL/uRntOQVE16Q+VqZ9uF0Ifs0tFXuMiMLCKBOLec
	 89Nbs/rU56sOvSsM1pQWn6FOh4kxnmaKu3w1iRC1ERVNZvDcMmEY2595x9fOfq+uLsSO1
	 95D8GHSWW40DJh/t05C2W8FJXmfY/fWLky2KlTFQ+TTxnZ2mk/pRQw66fbyT8LAYQzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE;
	arc=fail smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0EB606A332
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0EB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d26094beso13284807b3.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433967; cv=none;
        d=google.com; s=arc-20260327;
        b=B9d9QrlQHTFx/Pfo77syIjdJCB5FUzlt+G5d/qNO90YF/pD29EVv+ODT36SVKgQNlv
         NAxPtCQkC18iQ8SKpn1YHVyWsIeAKccMQ23esVdx/0mHTEvihImnZbh9lrZss6NAC9Rg
         qYRSwkMJNbbVCxoVM0wfz25pY918oIFOZN7j1sJLB82lNj/x0TtiEuzvtXRnmOYqHhLu
         w45CrKhtRN+9lhYv+obGMikOi0rATYwrIXs/SV+N202Teno85kBGknGSVbmKgQ8PGVub
         MgaQFE+b/pbJNTtqHL7w4Qx5cLbuv/JwCIt2x7U2TGDgFWWAaIjAtvfruLYMfo0DtT+H
         Jftg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        fh=bRpUwKHa3SGg5LhHfCWelKwXYSDCl9fhmMe/4rUAfYQ=;
        b=ODa6N96+nl2ocBaxbMCYmQv8f4Wt7edka6P/2V+iBmoAjN7E1a59sEMrpfXh9KNWOV
         uDL3VIkZUOwzejKYUnqRiz1VAqzNYPKkJQJyHdiuSahSXBCkGMHq61+bqgkU9ggQ+71g
         4JHF2MXFHvDWpVSVv3XubMml6KNT+6Sse1WTEqTLgm0Xb39QsYB1vx4tQc0Vl27FWweF
         6aky6+vSz1tZa4P2OLk+OOaJCNGyDleAs/P2tfEKskpsMa01OQJfFl8NAAdT7XM6EpC1
         jwCnpHhSNRrpfN8FPZAEuh1XgQ6Sbckaa1ffTKSc26ZjCxh7FWx6NoRZpbQjb31mfRPY
         JQQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433967; x=1797038767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=lv998TSEuwwG1cTAHlQcJHHziJctdJG9l5YkYTyQgypMfjS3wUqmS+ZVlFYJ6TUgr/
         IMV5DkX3iBA8J1PLLXP49hf7SYKIUDKfP8MJ8BuuE5p9AJRUnsAD9YwTP3mrB7Q2W80W
         /mO8ynGD2AABDen9aEuBOxY7TTe61kHiT9FrssVkSyzq+gXpkEibVD5JYrrC91eHITp1
         qc7PVAwOArdF7FvjIN2EXKKqDuFT612uAN1eY2P4TmmzmlKuAi94QecykJMnLjpKSgzw
         O/bgz3fFTYbqtlpHAop9VjMXqr4RrUoiYo9xysExsVRd44gCvY+7XKR4wQgytt6G4r+v
         Ds2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433967; x=1797038767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=hC3IVN2pK13NS+vBu8xlBXeun5jHdzgg8b+H6pkb26N8mCTth/6y3oWQc4tTW3YMeH
         6bqwBzNp1YKaMNtUQhGCN1pRDXTTgiYvOQ/qeSGXnQp6ZamwrYDLsP5ay5yHvxoNx//Q
         NmKyqyTYCRgRNpQ1BmNPRRSxtS6RV6ewk8XXPCokOxh1GTl7YJDrxZT4XaUQLyv6oOPl
         2icOGkFYIMyQMAVp30OF3Z0jHJsKfGAx/euzLzz5oDT+KhR0IZXoYYyL2QtS+VkJBQ2F
         FPUi986jtRIQCMwNJ+EQOkbIYXeddNdaVpuY4X8Nir7Dy51Z9aNPbwPa7lwXMYE1J4B2
         H0mQ==
X-Forwarded-Encrypted: i=1; AL+hErFYeZFrM4iyHTNcQSwsPtzqQioDGwNXiEcqK4K4t0sKuAzxgqib75LFAAxc1D8hSQO2efI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWx9pgpqwjzWRcFKEJqqvKZ01QwannmgTY8Of3yUQnMkT3+lZ7
	cUwKRmgmUS9BPML/yo2gbkiuNXjM5w4uSA0MPaztmULJqxVW2Hh4i9FC7xHjyHW6yZ4wMFXgxs+
	gJyHQFh/TsM+us19c1MfOeg1dHoZ7E1w=
X-Gm-Gg: AZFdTZdCA2XoHw1NRn7qDTf2t7DRSpsnCW3xKsFW0CILtxVNP3R8zHGfCUBUokD2OfM
	BkSwgjJuJu0rqK18PWxeDfqimDvwmcgV1X5hUmwiNTCzuTPMf3w3jPkloAUSap3JFHAGQWp0Dp9
	lF6g44zc6JI+mw+JWWBUqv8PBXbMcuwYEHqDNTtcQHZ3ZsQJatFvb1YnPY6pIKd8ZZ2TOZ02zpb
	Dzx3HKVEtvc57T2hdsI3fFFDgAfSYNNHBxN8vgkiGcJ7r48hHoqcElH4x2vYWwHWFspYfgP1YEs
	G2BdSncJeBwtjbMoZfMZhbfA7Evlbhx5CDU3ljfYYd5nAFsDm4Ecbn3LxVsyZiubnH2xGpvcEsk
	o+FV3cgoE1ZE0pdOedWrK22xTJ4SfmBFaz6F274K/kx1v4MQOe+QhFaVy3arHue6W6uNe1InA1S
	VF+teDk09T608Ja15L
X-Received: by 2002:a05:690c:6086:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b660658599mr19459247b3.21.1796433967636; Fri, 04 Dec 2026
 17:26:07 -0800 (PST)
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
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
In-Reply-To: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:25:54 +0000
X-Gm-Features: Aa3M54qpfyh294_2agCYt9tuOIUdNLImbZJ_fJqVGrRgEl312EzlWxLdb5GXmAU
Message-ID: <CAMw=ZnRrHzeB+woxvjV0ZkzbpGiZfxUh5GJ11wjhb7uKExBcTg@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:21, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > What has been changed then ?  Any context ?
>
> bpf lsm can do a part of this filtering already:
>
>   hook                 runs in  socket types      limit
>   -------------------  -------  ----------------  ------------------------
>   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
>   file_receive         recvmsg  all               final fput() in receiver
>
> unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> unix_stream_sendmsg() has no such hook.

Right, we need it in unix_stream_sendmsg()
