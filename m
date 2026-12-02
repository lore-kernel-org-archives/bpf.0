Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=ASgK0eF4hcordTi8k8d9AOSLZAk5VFioouIGjpUEtqVxnbLCuMfaM2riruTdTKvF5bw/
	 //HwzBR1cwC5bc+eejyiJDGMaLoDOsuxTLfzMU0VATXmxKitB5TN3KTQl2U//JTTgEeXV
	 2VP3Q7m70xT7mNhSojmk0svtF4t19bwLo3P+PazErUmfpQwgnYGNzE0oaJ+gS3lto68bQ
	 ELhGxtX8ZIWGVX3II1xRLQaGya2HoxN4n0yvzGCTzsFy9oyeWrL/h3Ms/ocaCMOZY1sJN
	 yKfjDakJYYRgpWnERfpP3F6FFHqpxzWEpF2KvzCA1XF19svlAaWgL0sEMoitlBP+H5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=zCnIgOVlYCIDhKmq542IYeyYcxMEGB8l/DkzPd+HCYVzPeWv1S44dMc0TUM/orwJBtio
	 4aVqwxbopnKOHggOyrJBILcbuUkXl2q1ea9i12caHzUWP7h4YjCNiZqXGkHGknL187ReV
	 Qg2E5V7rVaqymMAXhQzcMKhC/HDQWUoo/1gV4sFT1M6WqelHoe9OQMP4l0V0IbfBF0PSF
	 GpTDuY2rntQyS6Mrs0INk35uVAc3g5uj6Rl47IBB/V4WwyUQFsSdSitRc+3ZTAPcIMxTS
	 gCACSgurBcuujRfw4Tfj3aSAcVUHkPS6lWFt7c+kKeJdBdi3TP9+0F89S5zDPkT8x7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C12606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C12606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070781f63so6006106b3a.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=2BYf1gL0FlSTAgMDQxcMhJZ35qr1k4MUwP86FzfMVt/h6Vd0Hw181Nq8FoLK9XnVko
         HaIlUqKdbCVa5QGx0AZcp6Y8jwQsFQzpgoZq501xa+q4TeRDXOPAiHLMk+JTw3fJxE5F
         kYFA6niMbgw2VO5QrTXzkCFBEvNTDY3Q+EiP/CK5VQ2ybVRdnHGZTFjDWUoerWzfDNj+
         Fhqdbo/Xt2BHBTBi6SzYMQcbnHyS/bGyz5nySCqQ/cI3bjwQZtQhGe04ppmdwPp6DKdb
         mCX+2v4B2IhE++POVm2UMI1bnNCHohBYqTCzkXaPMWaW/uG21TRGYj+nlWsEqUswEowt
         2v9Q==
X-Forwarded-Encrypted: i=1; AL+hErGoSdqAFX7AIj0HjykwBKRbCG1ne4Ap8tNrVH5P1qS9x3L4eHmnNatPmafBKb/gvUrY95M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gWmrAomrtX1oPeFPot4GVVwKTwy2lcUy4U79LU8ug+VcyW9or
	LR8VwGtubzbSlNje85cx8eeThn99aX1RTCy6KgzD+nTMA6niElBd8f2O
X-Gm-Gg: AZFdTZdcGfqT4N+apOsUEc8inSujguUcF3SUGpl4FJ5YEfcScVwDhUIdKRXGtRscOqB
	b1IIXWRq0n/NwL86JSLpA45ZCXgFxYCpDd6vgBIEuPxQ3HuOR53tFveN5EDCN9HJCtlEWyo7X+C
	QZ0R2hE5jJcBdh+5LnfGzl0IF9A5G4/RHCEXMEgWxclxFu+6sLFPDeju2zdx1gMw5akQmpVfmXQ
	l/ev6Rxw4jO9LafILwS2jpdI7pQPq75DS50okYE/mbWHh3ftwN4wcEUyTRgFav4xbaZo5ro0YrD
	eFSVqFti/VlHYaVi9YwOlJxpXB7WNskOHLMLpJhYqxbbdRieKQBeCNUZwWMlknyIGNDV5NywvcI
	ZLSCPqIJsItfKmbhNxFrcR31HG40HBcODCr8SxqIlHgUgA5ga3VZ7OrzmjX2QVcDKqg8wltgIup
	eER5uVz0pJz/p4Cwz9Os03Z3ybGD+pxLFZ7q1IEEoiDqeuKeSufrTBIj2T/fZmyi2S24R2VQyJX
	MiGi0l0Al90I3Z8h2nxQiP2boXvyUz+9YyeA6T6bD+J5ShcDeJ0yWVT9zdwW7UcGbGNxJovYi+i
	hpDOVwGjQK0PlWe1KFGCZZd+wvT9d0kQ2UM6ywIz+DcGo77GcoFo8Y9+ZWbBXGGZUcVaf18Dc1E
	QgPsgOifvxe+SJ+jDJWA6wVVospCtPPILNTZmcSvj2ssCeIVcRgOvo7s=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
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

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
