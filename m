Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796487583;
	b=fTxH8Ve/8156vGE8l9Hlv8RiJwe4NQDnzVd+V9dXVTt2knNU+KwGVfuJK76m4tF8xrSf
	 baaq91oj8pZcZ5W8LBmhbLk5iPmVbOGcvuLW5z7+0+jYF9RgmPJpiqP3VRWVgIhRgbJ5u
	 2mXkDKliTKsn5a+XChnzQqVGghDM6/9bQfT/oEZhpdtvR3U+LSeXADRfTwUFvv+YaYXtH
	 NHkLsVYtoCLRS/fUEa0NvaKV0ij1ReGYQls1S6bcY0cvf7tKU5J+ClzDOMynuf4PAe38U
	 JEqbaJLEAuD+CkFmjQQ0GQX2KVf5sSWaDWwn7zSF3S5pvNELTV67OznIKgm4Wu35cRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796487583;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=Fz19yIORWB+ydtjXeet+VPsWpUVhvm1Vtcf+rqP81bY=;
	b=b4ctbgf/9Hcoz1oQNuqFvob75qLrGMywWzZjJM2lsx4ig43MJPbIbJvyuJCa9v3wMY3o
	 GmAK6gbnc4TjyZl7FwpmtRj60ytPnc5XQQu+T+L9vJVCd2Xm7pXId/hQ5aUT1u/Oi5fsF
	 JmTiGF5CSQrH2MB8KhyfA373fp6fvLNW1L6DjM5DFck88KWU3QHGUuzLhReOpMqMoLOyd
	 lQS/6U4UK+rm4Napj3U/UELHVYAB1Y5WzxSrJhD9DlqOjHWZ89e0u1isJ0Q9/Ww9XWS9H
	 AqOTyPvSdAIOyowIvbw3hir0M/wuh4WPGJZBVnk5F3TOucCtpz8gD6IOw0zdj+03yaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DK42OTer;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F3A606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 16:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DK42OTer
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796487581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Fz19yIORWB+ydtjXeet+VPsWpUVhvm1Vtcf+rqP81bY=;
	b=DK42OTer++Cn6eDGPAxUuTUe++7Djey9d3wvs1FU2uqS7oWKhqJr2uSOoKMQ13FYuVLTQu
	qHexBQhqIYF65PznTLCswNILp83QSsqobF+BIE7zemLowGnAHRi+aJw+pRttRDBPCE8T/3
	P5Dbr70fgD/YKwh2Gp1B+C/kjGYCfMI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-134-HlNK6Q02MP-GSndVS2_46Q-1; Sat,
 5 Dec 2026 16:19:36 +0000
X-MC-Unique: HlNK6Q02MP-GSndVS2_46Q-1
X-Mimecast-MFC-AGG-ID: HlNK6Q02MP-GSndVS2_46Q_1796487573
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 42CB018002CC;
	Sat,  5 Dec 2026 16:19:32 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D8F25C03;
	Sat,  5 Dec 2026 16:19:22 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 17:19:31 +0100 (CET)
Date: Sat, 5 Dec 2026 17:19:21 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axQ5ia1fxerhj3Ra@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axQ02FJTsnV-P6jA@redhat.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/05, Oleg Nesterov wrote:
>
> Not for inclusion yet. I need to recheck and write a better changelog.
> Plus see TODO below. Just to get a review from sashiko at least ;)
>
> The only problem is that list_next_entry_circular() expects
> signal->thread_head to be not empty, and as Nickolai Zeldovich
> pointed out this is not necessarily true in cgroup code if "leader"
> was already reaped. So change cgroup.c to use for_each_thread().
>
> TODO: we actually need an list_next_entry_circular_rcu() which we
> don't have yet.

OK, sashiko rightly complains that "replacing __next_thread() with
list_next_entry_circular() break RCU-only traversal", see
https://sashiko.dev/#/patchset/axQ02FJTsnV-P6jA%40redhat.com

But this is exactly what I tried to say in "TODO". I'll send V2
when I have time.

Oleg.

