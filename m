Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364299;
	b=xxBJS/ozEGGMeNZ9OfBsFeYeb4uMFPUUavZVZJnA1LNY8Iu7i0bE1lK4Kd+fBhe4HkTn
	 1fMRKuF7vMvTtwbnmlWNYq1tDWZPOiwVvL5gjNW2ARjMYylCrtsgDBFf20lLhIeDGFbC8
	 7t9P+EKL9WErByhttk6x1egAWjqt7wQb1LewYAEIAenoa5Zk2NBsMXyGIgWjMgQ6kH60I
	 rqOpzb8cNcd2hEd0osSO8kLECnXLoWnBaJc7Ih0thUpEW63NF85XcqvkubO0zJj4m8bPh
	 TB9f8W0DSG+N+pwruYHw7asGlCCVcSfnEjNApkRdal445rlKCXGnoNqBZPttDvG4gCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364299;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JtCoZmC8j/xhfLFgEGGH1BZ2wf0CsVTSFKzjXJhBdJU=;
	b=Nf22D/TjyPOXZz3bRnGl+RUA3LvcO0J7LN6FHbYPhd96viyUe3FWSDk0WPtCKWpT3vhA
	 YI9ZPJ8lum0gbVNF0+AefBrz2Ec8VT8MgfgffBedQRr5OPx8ixbTgtRdU9e00kqukJOX6
	 r8VBWLOK5V4AcrEqf9Eoam8Sc9ZwgYntqC/ZThel5TGrPSpHlKze5zfVYnv5BWlfDgs0T
	 6T3zRw9bpUSO+V6zfRaHXEDmSzk0Jh2WVmAO+LNN54+LMnhoa6Yhi29puMasgw1B5z9U7
	 tXQxMC7Ca0aN/FAnY1GuSQ4C9h4nlNEChedS0Apt2uenbdTNV6tVPo+DvM6MRnxf55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr;
	arc=none smtp.remote-ip=91.218.175.144
Received: from mta0.migadu.com (out-144.mta0.migadu.com [91.218.175.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1F1606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 06:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u2PKh3Gr
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CMXgoKqhlpdZnJPwOlhpMDvnI5eRYt01MYWt1a3cMA4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364296; v=1; x=1796969096;
 b=u2PKh3GrG5rQZ3qz22rHOPk17eW9D2We9EuFnCg7x2FyPW7SCObcEAjV5ZzzAHMlMfxXuW6I
 ue8VJts/mOC2hbhn4MZ+twD8yxFWjG9jZ9v9gTeCTr4K2/fUHhKdGfBUDK8D3hRDPl5qJKvvWbG
 tOXogtRgKW1Lsttm/WOJaUx8=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1ee98b970c043b50;
	Fri, 04 Dec 2026 06:04:55 +0000
X-Mizu-Trace-ID: 1ee98b970c043b50
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b01fed6-7b6b-42fc-af9e-8f49cc5c5ea0@linux.dev>
Date: Fri, 4 Dec 2026 14:04:44 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, KP Singh <kpsingh@kernel.org>,
 Matt Bobrowski <matt@bobrowski.net>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261202153739.57959-1-leon.hwang@linux.dev>
 <20261202153739.57959-2-leon.hwang@linux.dev>
 <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com>
 <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
 <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Language: en-US
From: Leon Hwang <leon.hwang@linux.dev>
In-Reply-To: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 4/12/26 12:02, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
>> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
>> **errmsg' to the perf attach helper, so it can return a static error
>> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
>> errmsg was set.
> 
> It won't help.

Okay, let me drop the change in kernel/events/core.c.

Thanks,
Leon

