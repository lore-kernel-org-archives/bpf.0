Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574499;
	b=JplBuK7IN57NJphGU9JmYEvoEmi3T6wkRd9JW/sq3xVEaRZWPLXNt3B/cPPAiFWgE/92
	 QlYop0PHV2Rkg8Hv2jjqPSFK0Yso4h3JQUvesWJjqK/yRGRD52nMtsv33y0BlpbMgRM5S
	 yHv2olpugvwGG+R7ZOfd1MzN78D6w2XKaXNBVM9i+3Zh57id4RpB1SuhD9Xwj6EDjQ/se
	 9rfUhGF18MnWysiKxH+ltrf8T41+L+TS0ejeZa6MZa3fskbj94iNJ6VG1pNLSZR1MZ81T
	 Nbnk9ZsUixLO3SPChbEEwh7bubUvDYCJDe7yYwHwSL7zBj3bUEiZINCHA1aEBfoOX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574499;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=E14CSgIHnZTfN7sY+29e89tBrkJralEXz+XwKpdW5JQ=;
	b=1sV09iqerLig+RjM5wz5VdAkyRLg6KxR74Qp+s9Hxkv65GPEpgSz5Mrb/5w31242su0v
	 hliRHwd7gauH2gNFAFK/ghOuSB6xu6egJVdThLGjtHCwdj6RV5N+uzbn9AjlfjCKDgdys
	 AnQAhAFCuGtcxTGmcgvcBKvpcoFLOrRJPVA90sYlEDZ1IIpbIEcphLTg3MSKX0Tq2R3D1
	 G1n6+0nJ0MjK8FpWMEisejcuLP1fXl90/TA5TKvGkkWhD3UiNMJl0RulJUOQy4I0PCHdO
	 GU679q4C/Dj4szIEoQaMivtgn0U4n/q9o3WPSqMUDj/5sP7Q30kkkgWt2RKBvgXeRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RajvabAH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A74606A33E
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 16:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A74606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RajvabAH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796574498;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E14CSgIHnZTfN7sY+29e89tBrkJralEXz+XwKpdW5JQ=;
	b=RajvabAHCYcu0LN6NBh/ZeedQ4XYO7sVtfHCrNkxW0mpZ9RkS6E+RWqBr0vxTGZ7HJKB/8
	YoHrKlhoq+fMAMACKHo8dnZUDQr2ArePtfMIkHUhFX6nTyvtz0juYiXh9PfD88krVK2KcX
	mvAgzK2suY6KDZd87h0WkJfptqt0LyE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-492-MGmN5zUrOSappdr-w9eCuA-1; Sun,
 6 Dec 2026 16:28:11 +0000
X-MC-Unique: MGmN5zUrOSappdr-w9eCuA-1
X-Mimecast-MFC-AGG-ID: MGmN5zUrOSappdr-w9eCuA_1796574487
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B54CF180057F;
	Sun,  6 Dec 2026 16:28:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 2FC281955F6D;
	Sun,  6 Dec 2026 16:27:57 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 17:28:05 +0100 (CET)
Date: Sun, 6 Dec 2026 17:27:56 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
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
Subject: Re: [PATCH] introduce signal_struct->group_leader
Message-ID: <axWNDGSeGWIQCV9y@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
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
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On 12/06, Oleg Nesterov wrote:
>
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.

Forgot to mention... Of course this (and possibly more similar changes)
needs a separate patch. Again, we should update the current users one by
one; so if/when we change (say) bpf to rely on task_group_leader(), we
should check what else should be deferred to free_task().

And just in case... Granted, I am not sure this can actually work ;)
I sent this "patch" just to explain the approach I have in mind.

Oleg.

