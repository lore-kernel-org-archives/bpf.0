Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171396;
	b=kbB6wTMB7jZ1HcIQJyF/l0ttYiWRNxkvBlxsKO9OEx1lmeKrQF88HkJmlgRa5NVrw7Sw
	 ykFx0Pruqxea6nPZh8TOfCRnrq8Adb/ie383/r0hn/qXNhsKsghgK5gZyrF1COjotrxzG
	 Yxt+CQwDMx/xf5iHvVzJG/pOHFsLkQetayYPvzHtWFzxRI8yY7sPolgq2xoWgY3Gtt/aW
	 AZ+Po1iZoxrFnjgM3kkYpgHz/+LF2ZDx46nIe2NfMzoIoLdTXdFH+cZVOfmDs1ibyVFqq
	 ob6rt/lbNs0dFQa0uMZ+VWrytaW/1JrYkQehV1JkNr9obPaXiF62Bbop8dNHFmD+boQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171396;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
	b=ERBhBPYAya9lQKTdRf66D+3Qop6LK8tKet7h2O3sRKZ+PP6lAhFyZCCvF+r9aFtTWy6e
	 yy0dY3sar/Xht8Xc1kpcnykNj+bW+0z2spHafwI9LYZqRkk3wHlTOdNd0OhsWX9Kb9VB1
	 S/Z2DClkYJs88zvZj12lMgo+1WMbZ2HqLa656Mtn1CQZNTWog1RSfR2GIMdv6l0BeGPOn
	 65YUUL+MMOXfivrAa1i6H8sSAfxj538TdxSm0S+2PTdG5IIh2k1pjFO+zBzou1Zv4NYYa
	 Q6qLQR8pZBOlWXXQEVpiLBhj5i1rOdeDQpyNlDzPT1YMNnavZ5iKOwasx/7m/XFyWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BHPuL89Q;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cpIrBNGr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF64606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BHPuL89Q;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cpIrBNGr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796171394;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
	b=BHPuL89QK973VMLDO4SC6W1jIhfFvs6brPf8EC6vxhDrXurwORcJOEdGrkNjVD8Q/hv2mj
	OunkS/f61u/cgL5OtTh7oi3j8wiwANFeR/nfMTsxIrw5VH6sYXmGPMz3cbXwPJq63DJ1ou
	y1zTOiiGTFbiupr60ynV5BGrXHRtWb4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-412-57CYoj1uM0GydRlDzM1wQQ-1; Wed, 2 Dec 2026 00:29:52 +0000
X-MC-Unique: 57CYoj1uM0GydRlDzM1wQQ-1
X-Mimecast-MFC-AGG-ID: 57CYoj1uM0GydRlDzM1wQQ_1796171391
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso88622135e9.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796171391; x=1796776191; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
        b=cpIrBNGrpwEuS6D94fjsQZicSF4muk2nMyxt54jpXy7KnSXg9Z7utD3f4wyLwQb9Tb
         mf7S4sgChHVW6ZFOIfGazYK2xRMe5uXttyrPDspTk1lDUQZ1kxobAm8CTeAeZVdNgV9e
         5v4FTMOWusf4KcHHTGXby/igpZBr2oNec4AUYuh17HcvJWJtd5dR2q74eNu8oifDOWgT
         yAOoMxAAnNvoshMOg0gvoKYMut41shqV42B0hrrbz5B+PF7vlOuUMl721uTL6rK7HmdP
         VNBdYFaL4nKPXikzfqrW5lm9tbLlMJLc5OWsKQj5xRxP7E8TQIcGKi4jy3q2fwNBkcgd
         DRww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171391; x=1796776191;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjrCFZxtgKaJ2DNtDu8vb3/QMlWdiPnR2opdw94TP8M=;
        b=v5C4cc1cYkfZomZbf05kr+b9w38GQHvXosstLVOupjl/z0QlIizNofEHuucSXzwZfD
         BThOzoHcZiSYwI+PmI9YSZh9ITSisminKQittx+hkclhBLF2SXNFhPf5rm/bLtSZU8vz
         4PaWlyKuHm1RLa8bzdyzKYzc93msR2mvqudsgeTPSLeOfriXkRYMM2bOOuZvtMr+RDDy
         UMzl0vz3WxoE+9tohJakkOfHY1qfM566dE2/k9+oEPstWEmSoUb0Zi9ZW42Yc/TzmmE3
         GHPHp0KG3/JfSDj/uOF14fzEoymrmWtJiEwn/Kn77UzxCvoKrPWtDIN5I/xL9aJQcbzR
         shjA==
X-Forwarded-Encrypted: i=1; AL+hErHjnajEKTfS1VCopHHfn2PMwEhpkH55iZhZYwG05MuEaEjyhHN+6G8gDGd0lqc1yl+hF6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AnQx2aEAtjLV8vtmzMY91piVCnZv30LhvpPypEOl+A1kt33+R
	9r/gsZiaQFClY2P3FFOGXRHVK126fOZuTca1s3KO1Jvb90Ght6uHsz1kxkzPRPTYqTTCrrvl3jq
	p+SgMB5RozHViCMRaEP66ir8ifSHtjVcSCwMP2gozZOL3fxft5SbiYg==
X-Gm-Gg: AZFdTZf34YD5XQajllWgUdez+QO6w0MN2YdmfEKwdZJJBOOy8uckfRVl7kY84KBAbx6
	u9JGxnsz0ayK1TasBaOI1d1ypKWBewzKZgvTXR69Ve7HMMl8T39Xzb15YvO5Qm4QIdypYBZHJex
	O/EvD6KwxvYsQvKlc7Z0UxxpNS7Bxo/HLusA6T8te9qfY6eDJYoIAzfLfKjbVDn6XLbNQ6FNQPo
	ifGgqLlJdmlLVgqaNlSIGA9xflxZwXoGfQjn6VwC1P2K9T7j+bh0ioYFKx+ZFzcH9kHzMFutpXL
	p99jbJubApvF2kcfFAsHJPHj52XZgZv0NBFeilKtjfSGyG4BKY+9u0lRc+o9vCo9sDEdmhpf+cF
	NWkvgWtJwTlod5X5lhqeqf+5XsTk1hde33Mq8Vce5vA==
X-Received: by 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bba5e18d83mr350522375e9.32.1796171390631;
        Tue, 01 Dec 2026 16:29:50 -0800 (PST)
X-Received: by 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bba5e18d83mr350522185e9.32.1796171390284;
        Tue, 01 Dec 2026 16:29:50 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm73694343f8f.51.2026.12.01.16.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:29:48 -0800 (PST)
Date: Tue, 1 Dec 2026 19:29:46 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: linux-kernel@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
Message-ID: <20261201192254-mutt-send-email-mst@kernel.org>
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com>
 <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>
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
In-Reply-To: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com>

On Wed, Dec 02, 2026 at 12:09:54AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:39 AM Michael S. Tsirkin <mst@redhat.com> wrote:
> > Add per-ringbuf pending count and wakeup threshold to coalesce wakeups:
> > first record after idle wakes immediately, next ones are batched. This
> > reduces context-switch churn substantially under bursty traffic while
> > keeping latency low.
> 
> Sounds like your tracing tool is simply inefficient.

Oh yes. Yet I don't have control over it.

> No need for kernel changes. The prog can do it today.
> BPF_RB_NO_WAKEUP, BPF_RB_FORCE_WAKEUP and bpf_ringbuf_query() exist for
> that.
> 
>   avail = bpf_ringbuf_query(&rb, BPF_RB_AVAIL_DATA);
>   bpf_ringbuf_submit(rec, avail >= wakeup_data_size ?
>                           BPF_RB_FORCE_WAKEUP : BPF_RB_NO_WAKEUP);


This assumes that every bpf program is tuned for every hardware box it
runs on. It's not gonnu happen.


> 
> pw-bot: cr



