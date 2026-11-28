Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795887590;
	b=d8aLRPcIEXKvFg37OThrbNVi3Ucp84Lem7ZND9z3aQqwqC+wAoeZI2f8A6cH5T7gc0cx
	 BU+14RwuEy5iG0t1huWFMZXiBY27Q071y0qbWwlWnu9VsHo8Cbt5h/9loPmrPgMnDjbDz
	 xDL8ogafYPBCw9OQOLbjtVrjUOepxr1RSikpsdagfprp4p3IusXcRcfT5zlN9mTYTgTH6
	 /rIll4uEm9DXzG9F7C1wgSxTjcxRO0WXRlxixoHXp78oncBsNXPL4ZxT29g4g1VR0P9Ut
	 b72NlI346Ee1CMWDJfxuwxxwtfkIVGbOfe07KhH2NuVkEinOrl3Bu7PaR0b8E/erVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DPsvdnhtcQ/tR4f8xsM9lCoZbg2vyp43Jjo6UrqTse8=;
	b=5d/xh9lJAsiAZ3eUgU5xZDFXcNp9808Xx+eJOdZ/nBwyAGkLhZG/VYivo9Ju+1UULLT+
	 /GhPbGhgpVlmYR4fcXr8qfEi/vZtqB1WJOrOLdEed4x8CFS8yC3nV4T5PTydQiVSD5BWX
	 nQa2c+v16NHjyAc6J1kMGi4Zc6pzHIeGSl3oZIPsbJ7xApzOnSpFBfZAbHdjVAs6yAMkm
	 8u2fpgk/2MNbMLVjhmR5nhvacId9+VoIBHk5OhNuZ/BsoAk4ihtKHLriYiQnOYA9KYG2R
	 H1TUFsXL14uhfGWWd6EXL4oRoBRTN2TtVWCx7MUg0Aem/81vF3UnLclMlRI/SYWzc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/ipviWc";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3497E606A321
	for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 17:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3497E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/ipviWc
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1726125a91.3
        for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 09:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795887589; x=1796492389; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPsvdnhtcQ/tR4f8xsM9lCoZbg2vyp43Jjo6UrqTse8=;
        b=i/ipviWcrQbf050UlNPYi8iFBOOLA44Z0qvA0fkZVlHK6U73/wnwLXMG7+FjBvOzJD
         ebdm2E0c9GDzkERZE9mIevqSjmb8gFI3P6mZCv1m5pZjVuIVa3Zxt9n9uNXcdEhGSSGS
         S5NW7xaYgsssrGF4ZAtlf083GtHZeaOIeT5KqlWiubDQzp4K/npPRToo0UTOppjhGZSM
         N1MAcVJwYy96KdaxcMH95GL3hEWmRP6fSZdxb53ddyqUjHxId42GG4u2461y6avayZws
         6YvhV2P898BIgTptvTv1yIe/bYerm6GVSP5y3+fuEVEiImTvsOBJe9q+MUEsfG/QyNxp
         eFZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795887589; x=1796492389;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPsvdnhtcQ/tR4f8xsM9lCoZbg2vyp43Jjo6UrqTse8=;
        b=gMbrhAXE2UzA2VfeTBvZQpmhhrNqgmk4if/arhb0ayxRj56kkRui5RAZLFf9XRsPvZ
         oAmHmiVtwBeE91rxOUOQS/q1jp1A+PJmr/E5fpfSG+aUIvL+v9XqCLPEUXO2l6sJ5VRU
         LXLJ2QudvcjM69Q2cgYeJmSwiOgazM/Z7KhbIaNncqZgF1Pf1Oqhnlu2S/EP1Z5/PCyw
         e1jMoPnKE19nCcsZNuGO95fUOBaym7IChdIstv2/A1YtcV8519DiLQDGDFaoZYDk/5fl
         yymiSLvh2SgP/HpUeP007CNpN61PyStZDlZ20Toau/HS43u7b4nCHvJiEWKVvB5nXNN3
         +oNw==
X-Forwarded-Encrypted: i=1; AL+hErHbcbsZ3p+IgyGXBOlnnHQzBTw6X/jTZdx1zm61rTqFtMlWDFrLomH8hcGmAqbK3GHk+c8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LOod2E+dTlbEnwUOwscsW437CINlFG2E+DWTPYZwYBy4gKeFt
	7YwjACWQHYftFXlW60tHprsjUx7MD7b/3DEB6MwGRwcsH73pB2Heq1dz
X-Gm-Gg: AZFdTZcBhD4taCTQ+ahbgFPSfjQtRWJaq7Wa90iQtePboCJz9UuM+t4+UZvqAhq+7N0
	+eHcTjhlnuGDWQqhTfOQyAP19BSo0nqkPGnVnQ7vM63VrnBv679k+OjR5XuvQrGx7/lzcBp6LSK
	1Gn6eCu4nl6Cs1Iepo/+feBgvjnoNeBoUnc8cEVYAeyvA1eDut4TAQm1bTX6iZMZQ3AYuEj38Y3
	rxkOgkVFawKx4nuns+XKERlvlSfrcb6cNzOiHxgIAljx5As+/WkBkLYt6o3nwl5E3clKUUVGKhY
	DMjqfpoHzKSEEp4ZiRRvfMdyuNZ5Nc1JJ9TToY7XPt0orQ3wXvOhHtTHA/Iham40WJYCxoH71np
	EFI20YX4EQ0b7ac34/6kHnHx2G51gJY0icF0UBr4dYkNstp0xCy9FKIO59PGbIy3Jl8zYZLE93P
	mtPqC7q860uCxJ/yqWWp+/NfDuRuZ595ImWxthNz1AjSnv754uaBz+/7fcuZW7yG5OsdpGAi8Bu
	6iDkpWc9aZWx8beXymm3djG//H08wuA4WnhkYlGFNwxZITNW5mWPx+ScUO5o5dEHPbC6M642Rfv
	prcc5Ezx8Kp/MQNG+1qBtXlG7TzFlWfxadVZPMv1hmFQpoKtbfU7LwZffFJrBmapUWCt66fD3zK
	YkU+ikE9LD0Oec/kOLMM7XuDjsfZOMCl8WA==
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b41c8d9224mr27424178a91.10.1795887589397;
        Sat, 28 Nov 2026 09:39:49 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm46725942a91.4.2026.11.28.09.39.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 09:39:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Nov 2026 17:39:48 +0000
Message-Id: <DN710OLH9HHX.1ZTIKOGZ6L7LG@gmail.com>
Subject: Re: [PATCH v4] rcu: Mark rcu_read_unlock_special() notrace
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, "Paul E. McKenney"
 <paulmck@kernel.org>, "Frederic Weisbecker" <frederic@kernel.org>, "Neeraj
 Upadhyay" <neeraj.upadhyay@kernel.org>, "Joel Fernandes"
 <jfern@kernel.org>, "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng"
 <boqun@kernel.org>, "Uladzislau Rezki" <urezki@gmail.com>
Cc: "Steven Rostedt" <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Puranjay Mohan" <puranjay@kernel.org>,
 "Bradley Morgan" <bradley.morgan@linux.dev>, <rcu@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
References: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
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

On Fri, Nov 27, 2026 at 10:19 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> Mark rcu_read_unlock_special() notrace. rcu_unlock_needs_exp_handling()
> also runs with .s set, so mark it notrace too.

Paul, Joel,
pls take it via rcu tree.

Acked-by: Alexei Starovoitov <ast@kernel.org>
