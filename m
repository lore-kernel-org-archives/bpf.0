Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356923;
	b=gArN5Zd/6wHJ/e8Fk4EK13qJ77GKgK6CNL4padnGgFT99IXck/jbud3zBLWEZmk8J8x8
	 cY/ruOZbFZBqSkD3t12GYBapuWonrP0AwAd+W/XyOnlI0L8AJSDkFtsKS7LuNvmpy8Yfq
	 xjOVg8/iu8ouR7ZySI9rGx4NZdenJJbbvgkki/YzyqNjLFnlqJ8WDZeY+Fe3LxhOoQKU9
	 oXq3SIPTvC7zSxkx+6Kc4elnwEhFwjL+dpIDPMS1XE5mpl4+ifqcwKbsb56KHwHpyvDeN
	 PEMiBcBWopR4XvLfxSjL1crUr4o1ijKbx3X2khdb3EAt6325ADbuxAwujwkG3VeXISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
	b=RB58poXgBTQw9q+XNx1XGY7VIuBW018/JRcjFZ44fE+kExuAJnH20zVG2osWcUuI5Kjk
	 t7k7uIG1n3O1yudKEPy70LHGvzIE99yiMItxwVRt/s5AhCeC2212BNyk4L6RufygMkPlz
	 J+tfCaPLewp5jMHuT0Qtg8+LbQFO0zCDRdbI+vNm1xq4kSGMApGhTPTC6t1uF8wi5qmbc
	 cf0QHnqjg46oXJALq/C4EG8ggLamc6LgXwfHxAiTv7dQgkVjogDq4y2niakox3ZJmzX2q
	 YFyLRQX1I5kDDNZoi9OCf+3wlCfcWf0LXW1IpvGDqvIuNZyauOH+K52PlTV3yfU+h+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65B4606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 04:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65B4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so166524a91.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 20:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356922; x=1796961722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=0q5dp3bj7kFe60IqDIeRDNGon7prEL+XSEAc0fF2QHY/1rGmKCtWtySS8km+1JHJ71
         HHuKWq2e/rHBFPfrEX4h8MaVscPrEtZXna8qzbFF5lCdjEo9kh2gGufE4mVzr+XWAW+1
         VaOb1PyFDArFQD5bEJU0nUdEeZr+h887KkaCLiVyUs8sXIwIVMH15Ojid4SPjSvQOQk1
         AYv2TokZGw7hrbjCTMYKrnBaGt3JX5tpB2MFCayxi6+JAY9BE/ABWx5pxUB2o4lCl6Ti
         Fgco3E8YBVIK6OtqcMH/5Tq+HkAd085sNr+UZtNA3HfO6x/rJB7tWyOaI64c85cvJJWm
         X1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356922; x=1796961722;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=KLooLtvvQ9+jViPiNfpE2MaG2yQCREOKTquc/nNlhiIO7zpcjJCTV9cJPy3uJuQ0JK
         yi9rgDNHaucCWhfu9lqk5EWWB7v7bAth4Z6X8LLfM1/twSrLNj+N2fQL5q7fvfQ1N8wi
         0s9yuoMEVBMT9s4NLG9h5z2owUPet++K5+jEw3nW6otoXeIytDAf8w04zlQBYjD8o732
         l1NDtgrqDbSKGFPoB6owYbXr48WMprCcR+B2F5nerjXzcAFI1xyU2+K1Q3TvcV+mi5wk
         7X5tgrbKf7WDms6YZMCMMVKloD23M9X2q7T5nH+VrIlmxi7+D+mrK69TaFBNTJIs5SBs
         nQRQ==
X-Forwarded-Encrypted: i=1; AL+hErGC0WNKHZ+kn62mnpQoLUh+XAGVj7pfQUw4jpHGVPO7reqC06Kf58MPWe8wVKLIRFy97fc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q7Us6wgIvbJEN+rd5vmDGfs4pLWrPrvSKsCpiURbUHGbowsFm
	k0u8fLpa8ywRvOaLEg4XNCEq4FzYkgfJyS58emaMfNBU10tRmBw9kjVE
X-Gm-Gg: AZFdTZc/Kxz5WLhN8z6bIhl9Lh1HJTrydm+Bum5XOsLaGXHjm6eSjS+9AvZfwcpdvhi
	VVVH4YXExc+X4oEXvKtMkLpNvI/Jz7oheyE9m2tQ+tXSDdp+VrYn4Ht3zUJgg5qpGQN/Dzng4F0
	P/ha5bUYld2HND1TLwDcoX/H9xciuUdL8MGsc52qgtz+HzwXvIR26aSDp0R99kTyut3+c8N4JxV
	hLN02kF1VNZpzOLgACEXotBZpjlvPY1pYwjE/2LKY/SpeOvha0B6tQDgoVwpxY5Tu+9+i0xR3dU
	sz7P9NRBX5eJ3QbmO059YMLkHwMIc3SBi2I1YY+q9y1lq31vNe69ndUuoADM8lhrWMwj5j1QoXX
	9Pe7hHvfPJPs/glhPWwiOw0KOG+Rg+BT+ylFDXf+GLIFslWKHv2f+USBZl5hf/aMC1PB4Kty7s7
	j8Fm+cJ09FzsNR6L0xePz9dtxMoylFoSEJZ+fQ+oNacPwKcA8oWZBzDXGJVoYW1CkVL/JHfAjOT
	Usnc/4qiaWrRh+vPk2Bp3eeHQ1eafOPWJ9bBFu36RsInZW0cRLsMok4hhUrdRTN4PPWH7mZA03J
	XngJGbML834088mjUXxcbMZRpoqad2M3jv7nWGHoZurZAVHaAFqO0mBu16wp4cyMXsxiVwn5h+d
	DgSGyYaGHLY/gTCqeIoShO4SAgqZUYM9qhA==
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr687212a91.34.1796356921571;
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm6994057a91.14.2026.12.03.20.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:02:00 +0000
Message-Id: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu"
 <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Ian Rogers" <irogers@google.com>,
 "Adrian Hunter" <adrian.hunter@intel.com>, "James Clark"
 <james.clark@linaro.org>, "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski"
 <matt@bobrowski.net>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-perf-users@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Leon Hwang" <leon.hwang@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev> <20261202153739.57959-2-leon.hwang@linux.dev> <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com> <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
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

On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
> **errmsg' to the perf attach helper, so it can return a static error
> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
> errmsg was set.

It won't help.
