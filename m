Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796123290;
	b=sm64SCo8BsGzJ42UQY+/4LkeNMGhPF9TRVquPhmzyjCa84jwkZoddGhUTurjvA5EcFk7
	 WT5mbG7hHx6IX0JEzY9g7TvH4IIis37vce5hfT2/SzxIlsBTYq3zoxvwEyY8Fq5YGVpvj
	 qrXk5csu9DlXXCmFOiA0HbGraVhShYcrv1jiTLt4AnVYy5YqKJAJzdHLG0j7saJ8m113K
	 iebcHj1l0cMag7HNW8e2I4yffXxS+tRVLqPvNgQx30YyKh3WT3NvgxJziKVCKWSXV/EXd
	 9eId4YmMs4DLI9R+2Nfk2n+q6VcPGCjw1ppbqljEdAHar/A4f6xo9XOzBxX4MI2noNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123290;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
	b=aT3Brg5NVMP3rox0DRv4bRXRfXCXr0IdQ0WymOC5AsOBIeLUPYCu/M7VJKtD5AATGer2
	 zA4jBo1ZYgqOLT7jY0VbYM38LkVRQp8zgXtq/SkQ4vzAnXslXRZLN/zpud7pqzkacHNVP
	 Hk7S/Fx0C1Dwxeq+O0LNkPVAuz9r+5tjslEenKPC1mailpJsR0i2PhdROBVOZB+E7aLzZ
	 MbE06lWC2gTf+jD8xb1DKo7YLEpXpf7FGYxrXnUB1v8wyThuZ7Sijlh/IA6SapCQe/oLa
	 8+4mvy2Cl3LFEJ0E1NmsvwjobwAOkyoCTsVzsB6gLriS+dOrmGJ0mm8MtdKOSYvRNWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXcO50Jo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZtZxAV9u;
	arc=fail smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720BF606A325
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 11:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720BF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXcO50Jo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZtZxAV9u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123288;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
	b=aXcO50Jo9H1pj4Vjs3h8gCT/jCCOM0HzeLVMX0kmpj/U7O8AErHl/ZtpxqTHhNLazYE/8Z
	aFiQ1MwWKxeZdtUnPZgqJjrOwIKbDSi0kRpBRTneYF5isyxy5IAOxzRcd09YAN/YKth6wX
	fhFgA6nwlrkmCMn8JBLK7zgv84E2BjM=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-504-ZSWaQL14NtGzWxEMwFhSsg-1; Tue, 1 Dec 2026 11:08:07 +0000
X-MC-Unique: ZSWaQL14NtGzWxEMwFhSsg-1
X-Mimecast-MFC-AGG-ID: ZSWaQL14NtGzWxEMwFhSsg_1796123286
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so7738913b3a.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 03:08:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123286; cv=none;
        d=google.com; s=arc-20260327;
        b=egV+79zTrJH5W3rgiEd6OoI0Y2uAEoUikmFAkPz4LWdhK4JqSl2YcI7OwR0OE32MlC
         /5BxKRRkZSLYpCsy1qWQUrRDrlS2NJ+jbBOsK7vDVbeMqQogL2oPEhW5ES5sDT+/sGFn
         5SxWHDnYLvNFDIHIojVZPZALKC1SbTPap1y3iF85wzi3U15EyYpw3gcQugMx5lgLp3wV
         yRROKNkhFwc9j/vuSdMQQ/bbrs6HnTYaELXy1e21hcOHsnIwJ0GXriyoKW09wJyp6k6P
         w+ksq0Y9ypY+2r1XQwV+27iqUZm/mpEzBRMBb7UyMyhf2Yj0SK0fofqgvZj/Eb5lVHq6
         1LPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        fh=+FW8ebO9xCPdzZIyAcCE2Cka86rMeo5ugKu1Dye4Ylo=;
        b=kKy5sCQYWtp+6xUXP5eBipFVAIEkCia2GpDS+Bbfj5T7Us7t4aeCfjDHJluvHLWAU5
         4COIyvVu7LKdSZ5Fzkpk0PA6IcbCewNXudefHuASVeDUR0mYKSIlr+MlteyF6GMxh40t
         NVe1tdjKdZHMlEsIcwOynRmPn7cFbk5hidKmlTVFX9eH4ffjGC8zjfvD47Gci7h3VD9l
         qfyA7tJk4E6/00T2N4J6P/wR+Y4N44XAdancXuCAC0JF2Nu/NWAya8muIL2gWM7LcMe2
         u5vz23Ql+UQVNNnNTsNM6g4K3WWqw3XZusZCFM9xXgaDxr+uCYRC8V5NWypYr0nTn7GM
         L9hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796123286; x=1796728086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        b=ZtZxAV9uD3/PGI3CmVpO0nQLN0seKEpglSaaYi+18srIgLoLaAiggGZ0V3CKChNXgA
         lecFtgnY2P/GirE41VIql/jvWmb7AjLUXhfCUul0Pch2Dt/HlV++1twLm5Lg8qFwlipF
         EREs7lrdBclAk57xMuu2jsv8Y6Az+dIYRSkZ9CVdxYpZ77761o36U3K+P63d9Q78Unsm
         ZrXMVz2VbRAR2i2LcR2OZAVqjK2xj3KQFi1SBk4wp43bWz7a0Y/rXGlkVDbzpHbRBC4R
         yVIZBDD1fxo41ZJYy41yI31cbHxRgUuHixnBfZhsci5lJP4Jy5+m8Kq0gWbbe5WYwFnv
         gMZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123286; x=1796728086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xa+BzdYbayDqrrbhSVIqhi1A1ZvjkosXHoGLdTmtAH4=;
        b=HyNTjFsyHK8gILfADskewbzXOXaQjlZulmLzCaRKvag/rwJ60E/3a1uKs7ekVz0HJc
         kPLzxiajdus3iqEJryf6X4350OLWBBRjo0+ij3QSC5r6JoReOQifIasX3NWxdD2UDbSn
         FGtTw1Lc1jgpFENzQA6Rg1PYBPVHY47R8oP4MGjCiJ497AB1xeDcCqTG/6PzZWmv9AyD
         E93q/yKRT2lmmIo1krQ/8ZPF2T8qZjYb0BHA3x2/eJeN0AVeOKzDw5N5wQHUJhdmGzkN
         xulI6/UOtI+ib2gj9N8eDYQlCtrjhP+vijqAvSd3mArWi9S6/H86EJhn8DkoxhCFecv/
         zuiQ==
X-Forwarded-Encrypted: i=1; AL+hErETr3cyp3vT6q73sZhQiINhBAgHcM7lPjXWvE2k5hrV4ZgHaztOXdDGQHhC7ohpblotjb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4erF+kAKnryk4KxlW7NB02PaLkt66R7vqLYiokZC2qqek1sJq
	PRgWXHXfTmZ0X5uCQZi+pfjCqqSQdAkp4Abp/m/LVtnsD0tseWUjG8EC8p/6Rwsfdx40TooaKij
	bhzU7KHdCEW82nkpG5u/6txWMQPZhPNQ1VSA9q3W46tViTVzYa6Wt7wDs1CCfiSLbRk8kHDUxUt
	dBTkr/pW7g9jdXZqSFJPkniVfjIhgA
X-Gm-Gg: AZFdTZcCGlxYqo+CbmKZVFLJjUjNojPMi9hwvt6Ndgllc3XI+iiTLdZdtlD2Ei904dH
	5LSH0ByEZpb94nuR9hULZYXW6KEd3lDRLgIpZwktsMbDyafJMDdMIOt9yFb5ECRGP90uWPbSg/z
	at9zSQ6PinozKNovhnayPol/MW+k8AlvpOWONi0kCl1wHyGaSs3TMlfKMi
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id d2e1a72fcca58-8c87d51edf1mr36696889b3a.59.1796123285740;
        Tue, 01 Dec 2026 03:08:05 -0800 (PST)
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id
 d2e1a72fcca58-8c87d51edf1mr36696853b3a.59.1796123285221; Tue, 01 Dec 2026
 03:08:05 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com>
 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Tue, 1 Dec 2026 12:07:54 +0100
X-Gm-Features: Aa3M54rh_LP3bQ7v8d3l2W2bC5u4yOVEnNxzzzBqyNS1M-_hSyIFYPXmA6sBaJM
Message-ID: <CAP4=nvRWBc+YfzEPDYAvcTkyRq5nLbNGfs1dkq0e=UfiDDdwFA@mail.gmail.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, 
	Tobias Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, John Ogness <john.ogness@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:06=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 02:56 AM Gabriele Monaco <gmonaco@redhat.com> wro=
te:
> > Especially the events channel has the potential to flood other bpf_prin=
tk
> > readers, I'm not sure whether that's acceptable.
> >
> > We can apply filters for rv, but then any other user interested in bpf_=
printk
> > would need to filter rv out.
>
> Well, yes, but one filter drops them for all trace_pipe readers:
>
>   cd /sys/kernel/tracing/events/bpf_trace/bpf_trace_printk
>   echo '!(bpf_string ~ "rv: *")' > filter
>
> trivial thing, so I really don't get the idea of introducing extra kfuncs
> to behave like printk-s.
>

ftrace filters are instance-local, non-global instances are unaffected by t=
hat:

    [root@cs9 tracing]# echo 'pid > 1000' > events/sched/sched_wakeup/filte=
r
    [root@cs9 tracing]# echo 1 > events/sched/sched_wakeup/enable;
sleep 5; echo 0 > events/sched/sched_wakeup/enable; head -n20 trace
                htop-54386   [000] d.L.4.. 358269.229286:
sched_wakeup: comm=3Dkworker/u16:2 pid=3D54396 prio=3D120 target_cpu=3D000
    kworker/u16:2-54396   [000] d...311 358269.229291: sched_wakeup:
comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229304:
sched_wakeup: comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229340:
sched_wakeup: comm=3Dkworker/u16:2 pid=3D54396 prio=3D120 target_cpu=3D000
    kworker/u16:2-54396   [000] d...311 358269.229341: sched_wakeup:
comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
                htop-54386   [000] d.L.4.. 358269.229344:
sched_wakeup: comm=3Dsshd-session pid=3D5653 prio=3D120 target_cpu=3D000
    [root@cs9 tracing]# mkdir instances/new
    [root@cs9 tracing]# echo 1 >
instances/new/events/sched/sched_wakeup/enable; sleep 5; echo 0 >
instances/new/events/sched/sched_wakeup/enable; head -n20
instances/new/trace
   ...
                bash-54314   [000] dn.h6.. 358299.447640:
sched_wakeup: comm=3Dirq_work/0 pid=3D24 prio=3D98 target_cpu=3D000
        irq_work/0-24      [000] d...311 358299.447646: sched_wakeup:
comm=3Dtuned pid=3D1447 prio=3D120 target_cpu=3D000
                sudo-54311   [000] d.L.4.. 358299.447699:
sched_wakeup: comm=3Dkworker/u16:0 pid=3D54147 prio=3D120 target_cpu=3D000
    kworker/u16:0-54147   [000] d...311 358299.447700: sched_wakeup:
comm=3Dsshd-session pid=3D5726 prio=3D120 target_cpu=3D000
            sleep-54433   [000] dn.h3.. 358299.447932: sched_wakeup:
comm=3Dirq/54-virtio1- pid=3D474 prio=3D49 target_cpu=3D000
            sleep-54433   [000] dn.h6.. 358299.448000: sched_wakeup:
comm=3Dirq_work/0 pid=3D24 prio=3D98 target_cpu=3D000

So this works only for trace_pipe readers on the same instance; if we
want to filter bpf_trace_printk globally, rv has to set the filter in
all instances, including watching newly created ones during the
monitoring, as instances do not inherit filters from the global
instance. I don't think that would be practically feasible: it would
be racy, and the user of the instance might want its own
bpf_trace_printk filter, conflicting with the one needed to filter out
rv.

> [cut]


Tomas
