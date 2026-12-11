Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994369;
	b=h+2hRFGBjvw9z5wR8lFYKmn2AtIrNwqg3W5LVW3spXiFUZBy3J152npXlN5/QSHfKtQO
	 BTE7jhXMvquad+yunIQDZKYCl8gkfnJnWul6UuSvxHOXYTiakFmYWvIwp5NrpTwpW57G6
	 IDXzQh4pSabwxp51cqOmZ1U1Ehd2mgtdLSdAZCZ5QfkoEyItqvtfJxKb0PT+3LY1vaPRO
	 wnKNhL2ZSAVEBuFTwyiXLJm6qOuGS4PznX2yrV8CBEtuxAScmoemMvcRwpoZs9wTv8jx0
	 rLi4y86PKqueb+kyFuVK8nMf3ZgGG6rhJ27qRlWmausYrArHD8LTEFBufcbFmnfdnzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
	b=I6HyCP3eYqiautRAZMz/s3nrpvzL/quCwxrRhdI+mk0pWWQra+JhN8YO4kcXfnJN3KAB
	 z8MhGxT4urZBwTXBkrjlqNdC1i5BxjSWkSbOI5OVWlQiLzHsqvUZNmbRcHHwhjXhMYNWw
	 GqHvZs6kOcme7CNS0/SwgPpLXooFcHgtPv3CYZu+CgRlNP5Fo5bTLQOEr1yYdJpglVMxl
	 bN6xQ16aRdgduICrqW9uyzVwdjNmBhmTIANUxpdcy5l1IkvcU7JF9KMkXJMQYpa9bHbwF
	 zO7sSNCvXG4SsKiADrTd1uU5pB/EklwtRGTBCXbt9DDQq/lq6KK349Fuu6X28lSoM9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sw3Pykz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D59606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sw3Pykz6
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67bee1f693bso445501d50.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:06:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994368; cv=none;
        d=google.com; s=arc-20260327;
        b=SfsEnw6gUsJudqTcRDQSBhhlVmcIQ8XCHLztW8jo60uj/EnF7JmswBuNSuOsscBAEN
         ZdvKZlsg/7GiFFxNRPX82o93s0Xpj0NAYmiAqT6HBtOgHRNWoX6D7ot6FxPuESQ/vEpa
         sQIEv2VeVsxON6XezGEydJkRv3kIRFC5H6bnuB8Q6mpKv5rZ6yUxyOI8QPaJtn6AiT/X
         cAjHIs2aI4M82C4ZQ0cNHbNERBtg36o4bErFPB9GYHU/LP9qSMzw17wruLEquygY8Xnk
         xz/IpneiDUMTzIGlHMuxVsoNWTcenMbs4jpDxchdgBJgD8bzkQy2gYayVBHJnmpgqRWT
         9XAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        fh=qIwY5C2F30xfLyuEXbewLzgOtQhPhAgj6wNTw39guz8=;
        b=QJoho3IRg2OWbBn6Y/5xfNz2HM1+9FCDAkzHbPU6H5o3vyRn0+2U1NWAPUyB/sc/A9
         cn2Ea2QVasgKZEw27+cLKVpc91eGp+1kvbXf6puFhqdclDIHkKW88JwuNoVFfkzl8FjQ
         PdxIvQcL04AIU3U4cEmCkMgAASEASiLUj8vbxHFQYuSfbX9k93rCB5fB+MOoiiCcKjIP
         7dXsHFezmk7Cor4rsDRl72m3hULzZoWNZN9UXM7XpO8H/6wlVLyeJi+77wXQGK4X5f+9
         WpN2+wNGA2NtVfs7ZWs9vKB1R8jA8uI1XP/PkRFjs8Wo9Eqhdm4lvbU7XkGHzUTkhl7w
         wCVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994368; x=1797599168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        b=Sw3Pykz6/T21nvplUyEwljF5F6KNXz6icEtskG3KzKeBXe/q5tZwOAZWazscAty1PO
         hubTJmalyG16VqlZgiQqNFrH8pYqV9skbaZkyN/Z05pgRw0ARxnZTrKWEBTtGxReD8+x
         mV9ImqS3iWe9LeYZfSi+Dy0Kc9zFpemSt/sL0I3M+rJ/LecbjJRo4ogCGgMOgeShQE18
         CcGJIfXZaeSr6QsvOaGuiwAAzpmnEEw3/HxLwexZxwjKxM47FzuVj1rbmNPwjjzavM1S
         qic7PvDuzLro+SJVG3/wJLwhD/6ij+wY7Sv42PxfavSIrugg6dm779OKp3ODW80WHWLY
         3v6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994368; x=1797599168;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCsfdreINm6yrMkSa35V5qmgRMDLvy+3oirXbdZA9iQ=;
        b=W2yYty2wGiWFakY9Xck4A2pQZrTT9M9ptnBJcAGseKvs/Z7a25totKHYTP1jlYEikF
         L/IBv4vFHbKKuEiOPUUDLj1F5MYVeR9y3dfFuQFlJZ/lnnrQ1qY+nmvETao2OWNkqtSQ
         IRoxCtJqb1gbx7uQ/C5v9qAtW+USTrxJ4lcwvUcJ8ydHgaUrnLK7QIhBjyZ8ulWHMgBJ
         XleknjELyr+k2lGkT1qQgpju1ddFwzOoqVP1Dd+Ni7aPdHZRcBkIaNadER7TW9Gi8/pR
         ecwpBtfMuLZwTxBMHgSjwa5kjKbTAC3Uh3v6uXwvtlhzzOYnW/qhq3PVR6N84Gk31B1y
         YCuw==
X-Gm-Message-State: AB4q+uFujJNd94Yy6vPMst0OtWgVkwi5FPe5jjR6gaJpkTPXCt4+p+F9
	IcEw/kEsvpPHoO5d+hyMbyhdoq/Hn/CZQJTm2hZ23pOJonu7Cy4uPxxfQPTK3dkMeLbS1yBI6YG
	j54ANyTiHQsWqoaJKFsbVC0eEqG0WVzgNZVEwNo/s8A==
X-Gm-Gg: AZFdTZcHq+8Tidduu5Q8bHV1zYg+F8zsNY2NLhIeomzZuoDI5klpRZloGBbvU60F6b9
	WseNpcs9LAuNkU45TqkPNOKXeqmoLZB5iwTG0J1Kukac2lhaW6mNsECFYA4pLCWiqU2QJ5MCuq8
	3HtJbE9utxofxajAP1BYjCaaGqhXCBXYm5Jp7bwmCp7MB2ZwiGQ7XyEPZPfokpcQdfURRYsR2Y3
	9lrNJHBJqK4I2NVXL5XulmUw8b/iIh6CEqP+wUHAYjiDfXB7ixxkf4JRe4UxCoSwyufqb4c9FeN
	2B2EOecFQkI8iEoBAfWnXy+elEaA4MSvZLg3V+NxXzeIRzBVxA9SIO/sBuPyNqou+3WPI+/db0v
	empfSMMUIrQWbrY7cvGLhjGNe4W+WpOBPdGXxUKSeqY12yY3VMctbGPp0iU4=
X-Received: by 2002:a05:690e:130e:b0:66d:1877:121b with SMTP id
 956f58d0204a3-680500aa1a8mr2208948d50.32.1796994367701; Fri, 11 Dec 2026
 05:06:07 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-2-a.s.protopopov@gmail.com> <sashiko-outbox-261260@kernel.org>
In-Reply-To: <sashiko-outbox-261260@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 11 Dec 2026 14:05:55 +0100
X-Gm-Features: Aa3M54ohLTyf6AddTCQjb1g624IXfKVK5qZRGvTaZEbefbylxpyraIux3ssaTXQ
Message-ID: <CAGn_ityq62BLnTtafE51bHNAY1+Xd10VVeUdhNFnALLFFrTthA@mail.gmail.com>
Subject: Re: [PATCH vfs.bpf 1/3] bpf: Let sleepable LSM programs read xattrs
 on more hooks
To: sashiko-reviews@lists.linux.dev, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Bpf-side sashiko found some issues.

These will be fixed for the next version:

> - [Medium] bpf: bpf_fs_kfuncs_filter() breaks non-sleepable LSM async
>   callbacks
> - [Low] bpf: bpf_lsm_func_proto() needlessly blocks non-sleepable
>   bpf_get_stack()

The 'High' all seem to be pre-exisisting, and we need to address them
as a follow-up in a more general approach, as was asked by Christian
in other thread in bpf list. (The "read-only hooks" added in this
series remove the deadlocks which a program on the hook causes by
itself.)

> - [High] bpf: eCryptfs xattr reads deadlock on newly sleepable LSM hooks
> - [High] bpf: overlayfs xattr reads bypass read_only_lsm_hooks via
>   inode_getxattr
> - [High] bpf: read-only LSM hooks leave bpf_copy_from_user*() unfiltered
> [...]

Cut off the full output, it can be found here:

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.99=
4655-1-a.s.protopopov@gmail.com?part=3D1
