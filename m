Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711680;
	b=l7RZ2kBQzHcbEWjgDONlnyjl0JWi5zWRqK3XxUU7exkH4SvTT3b2QXGGM2iG6RFOe0k1
	 u3vmHj1dwyuuWejs279VxE8wPzud8ubPMus99ICImL1IflBdbLWnFFScT38DWXtHad47H
	 DkNazBvNdN+AjlQlKaXZsTcFXjbROqRY8IIFhRfg1qDH686Gt778HdpE1xwnCldyxKUHk
	 TJ4bhIcs1xN7ucKJe8n9bxQorzLg81OM5H0N40RWcNc/n8UVfs8yTNE/mBikMGlKrTDpA
	 VVVrZtVO7DND5y+ammdrNTW7CuRLn5Uo4rV3Ub03l11iq4H5770NlE1xoOTmyf2hroQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711680;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WyLemj6xCtn1jsWs8Lu9mu97oOgd0lIZUDBXngwKO8o=;
	b=5CsRTMT/0Nx/UwxFbLgc2OQGoA7miqkK+R2222dTJUuYtbi0syHUFuBzRFCj9yppUvbv
	 upg26V/XbB5D7UeNkyEqVG3Owc6yMh0EhYfAS8kzejve/MpB/PXZpZu6BfEcz465l+Wlc
	 RYpMv9yS0+G1zuMD9IzaAw7AItFkgqza7bbpf5mWUszgO6kwFt5yGip2xaxL4hHU5C643
	 6bU93k/XS47ecxhUm/8VhpdlVVsQfrXvLHWWCHQ9J9WwrCYFRu5Xh51XHXoc3hDq6mzJj
	 pP5k0hc7D2j5SE1kC4UgW7i0jLzMA4x8Qzv/9DnCZlktbIDyBGWeNbAGXY4oId/0kbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+ZLuL6w;
	arc=none smtp.remote-ip=91.218.175.154
Received: from mta0.migadu.com (out-154.mta0.migadu.com [91.218.175.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B713606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 06:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B713606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C+ZLuL6w
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SIcq3aNYMUB7yMBndcYFgxrH0PhQis+wx3ZvOgDRymE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711677; v=1; x=1797316477;
 b=C+ZLuL6wdxzMHz6XtA6Xf44ZjzgDd/1JPc43ZZgYgXZIiDTtKjmHEhJfcgWbm1BQ0wIaJFxO
 vtDiwED2wHzXm9ZnAROJQxX4NL9e8sL0YU+aD2/bdd1YE54LWOmVFQROSe3tNHiJ68TaBBmDq7g
 rDBzivpBbemZuNOaJEi+QZFI=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1a529be294ca7dd;
	Tue, 08 Dec 2026 06:34:37 +0000
X-Mizu-Trace-ID: f1a529be294ca7dd
X-Migadu-Flow: FLOW_OUT
Message-ID: <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
Date: Mon, 7 Dec 2026 22:34:31 -0800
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
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, ljs@kernel.org, surenb@google.com, david@kernel.org,
 vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org,
 mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Sounds good. I'll pick this up.

On 12/7/26 8:30 PM, Alexei Starovoitov wrote:
> On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
>> Are there any plans or would any help be needed to move this series along?
>> I wanted to share that I tested this series as of e34ea5098071 on
>> bpf-next/for-next.
> 
> Thanks for testing.
> I didn't get to v2 yet, and you have the rebase already,
> so pls take it over.
> Don't care about authorship. Feel free to tweak patches the way you like.
> 
