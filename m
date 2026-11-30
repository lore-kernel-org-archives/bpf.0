Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067265;
	b=4gU0rIwRIkJMbE/wjPKWsW2PvUy1+ULVaZy/XE6mOQsDL1N2IPkYpwhU5yGzO/Em7tnF
	 2h6U8pjPOVIvP9hXq4HYBNupoPrOQod1EcJ42Bx12jv3zRB5l7adxlVi5zsYIAqwAVnzC
	 QVxu9QISHOBB3KfbD+LMT7wMYk5x56K0U4lC5qraNy+MGGUn2Ii4/jPvXBTApjvp20+LK
	 ATAjUmXMGI6ewYxHiymwObexloZABy6ld9Xv9E61SBCCtXrVjSWdZnXBDsfTZp3NlkItY
	 tk/Y7XX2oBnmwtEuyGuFnYO8Scs3J8+7HwZFYdXnOliICgpP0/Wz1SlafxiUJTfRn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7v4txuQiPLwaV4Av4IWAgAhZSBa8xuRFCppVrJ67OMY=;
	b=0kPC04nC5BjELEzZwyS8MByVqyUYRGPcajV3mgApDpG8Cr5aBQyllU6dt6AtXIPmHMwu
	 +YzZ9klxsIrWiy4w6Nn1QI0rg/p2u146QeI6Hx7DJzDoreSNpNUXzzLiMb8nOefC20hzN
	 LEf9ovfAMfQZXjx3NSpX52KxgFbrRi+NhSb0NBvza7m0Kamrk3EwAUDjHxbASS6dPBZM8
	 /V67r/BV6phRTAeRahaeIR4IeLwlww+bARkjLSEY7P4NBawOzf0wL/u0HQav3lxjlzB6m
	 u8yzeRjPYW2g2dOsVbs+2Qz1yqC0A/9vRz09+S8EcCeHE5HZEThPDWFFymxXYVZWDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNpYJM15;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A0B606A327
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A0B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNpYJM15
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a8eeb3386bso10747144fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796067264; x=1796672064; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v4txuQiPLwaV4Av4IWAgAhZSBa8xuRFCppVrJ67OMY=;
        b=aNpYJM15CaYSENpHjJbN5UXyqjucUORervXSEkOQ9IlJqvcSmT5iy2x2cnS+No3qls
         8SMiOOYEpCfptEG0zSEwpnpJH7ZyR5EhLdkNeLPgTSF3MjkaVCXzavco4ji0qBancjaP
         FsdfSMuEy5N//ilqRp+pgH4QaMnNTBS1uAH3mRZShMkNl3Cfkk17LhXmVtyDzVAYp2dL
         UMEXzxAYXMC/JJicjDk99RG9Rsff5G0wCdTHPuuhCe4sGQa5eCVhQIGbV07uiRzut2v+
         oFv+rAcXrSMSq4ybIloeGjSydRq5tKZ/SQizAkdZ3QPUPAGCFpFi/tAy0QpkvioiaWrj
         fpVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067264; x=1796672064;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7v4txuQiPLwaV4Av4IWAgAhZSBa8xuRFCppVrJ67OMY=;
        b=EDrjr0kMEi0bWoLWrsyHuX+zImgo89VpJ6IrSw3G+c7ZTO2Aae7Oi1tMJyIenw8HIO
         9/D3PZ2vfrhIAtyEA8n61KPyQZGxys0nPsonmNQ1XvO/yOECmFJtU59BaFN/4LfOLu4W
         F8Zk16zK9XK457SDLwhPK5SlSKimWsMZvfJ2SgfCbmcyX1pNDZk7lrHApefzLwB9rJ0o
         OeIfxMD/1aFVvuNvoer2d36GiRY2Bp1kQL6Chz2f2BoFFolRYSornllSewluFu3IbYZO
         2+wBzsXokbOfxRsteEiJUpxXfhnfzGvIXqr4kijnoZTLXBmObSYZQeY4WA/hyv4ViNaM
         OIog==
X-Forwarded-Encrypted: i=1; AL+hErHHdebk6/QtsdijFcp+r3M/NRhpq+lA+bH+A4Enm8YNC//kBST0Kf3oUqsEr67rKul7mio=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xu6atIl8VRqdOyto1qIF7o05Kc6uDIqLhlHR1bbfiJm2II6Wu
	c0IKSTo5re/400+XWFzJnr1WyONHItfY06dCrXTQ9p9g+nLeXHFO79gLznXHO/snmHcbmhqqvAF
	fBAcWJeTRIw==
X-Received: from oadwi19-n1.prod.google.com ([2002:a05:687c:2353:10b0:4ad:5fc8:fbd4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:7515:b0:493:4f6c:c82d
 with SMTP id 586e51a60fabf-4bc8434b60fmr21937255fac.20.1796067263337; Mon, 30
 Nov 2026 11:34:23 -0800 (PST)
Date: Mon, 30 Nov 2026 11:34:18 -0800
In-Reply-To: <20261125131755.GA2668804@noisy.programming.kicks-ass.net>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125005108.1020003-1-irogers@google.com> <20261125005108.1020003-3-irogers@google.com>
 <20261125131755.GA2668804@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130193418.3575308-1-irogers@google.com>
Subject: Re: [PATCH v4 02/19] perf/uapi: Factor perf_build_id out into its own
 top-level struct
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ian Rogers <irogers@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Athira Rajeev <atrajeev@linux.ibm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Leo Yan <leo.yan@linux.dev>, Dmitry Vyukov <dvyukov@google.com>, 
	"Steinar H . Gunderson" <sesse@google.com>, Stephen Brennan <stephen.s.brennan@oracle.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 25, 2026 at 02:17:55PM +0100, Peter Zijlstra wrote:
> On Tue, Nov 24, 2026 at 04:50:51PM -0800, Ian Rogers wrote:
> >  	 *			u16		__reserved_2;
> >  	 *			u8		build_id[20];
> >  	 *		};
> > +	 *		struct perf_build_id	bid;
> 
> Why not remove the anonymous version?

Good point -- we kept the anonymous fields in libperf's C struct
perf_record_mmap2 (in tools/lib/perf/include/perf/event.h) for
source-level compatibility with existing callers accessing
build_id_size/build_id[], and mirrored that here. Since
include/uapi/linux/perf_event.h is only a doc comment, removing the
anonymous version here is much cleaner. I'll drop it from the UAPI
comment in v5.

Thanks,
Ian
