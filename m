Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455359;
	b=0MvdV+wSThaXwQvMMQXzpVd+fZcYpdej4x7sHI+J2PW4er7y7hBFLxoO2Gvy8bnkGgHd
	 3GIZ7jtdQPCXXsqxeX1Hcu0NWcTvnLDYGL4A2EIq5Uyi33xozSV7TOIxwIvNMOkjo8BxX
	 IS3yLbG2p8+toKcYnWwAYt3ArMHKIxARTPQ3t73UNy4yhW7wuoReEdt5uBR/+jUhZW3TC
	 of8iAHuYGIcOBmk9i46w32FGiNJG9KJxToRqEv7qYGZOGlD1ziXjCog/aa1GB1JpyFip5
	 YoUpQMxBtn8bV9cKPKGKesBMWc13AMp9q8McQ0xqsIEsgWuUHyMejzYzqVJM6sB6dBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
	b=EmtORglFlvtUj0YV8eu3m5IwNd0l7mlvY8leigPBWEoPUG8lYxGAcpcytm8cWaokB3Vj
	 ay2e09S79kK4kyM0NmTfrnUAdzHn3g98uP9boXhyqubA5kR9TCCJSYjJHsH2dcWErMHJG
	 oTjSyQGRhaj9Tf+V3ae56vc+M9dUp1biPNxwWITGz04yOG3YO+AidzIqNE8jA5fjWehie
	 psw4tqH9sJb0hrHYvG+qnWTtZiWXRWjf2hS6S676Dx81nn/jggBXgR9M8ymZpMNn4/PBw
	 uwfB9gZFcVoRCIonVODTbQbj5DF+0Yfr3MnZC7G0GOI1M9+EOBGkaQVnQvRmqy511hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAgdGyDA;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A269606A332
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A269606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAgdGyDA
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so963395a91.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455359; x=1797060159; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
        b=gAgdGyDAwzYlq+X4f/i8EuP0yr7ohoh9oNeEm3lMNd9kIYuOL1iLAA/hr8wknPaeqJ
         MqZWGRxaS6PVXFnArVzWiy6NMiEdCsHFtZySh3Aus/tgDqpbzy5swZH+KSF9crYP3uj0
         uiMA+t6lBN2jBdYuEK5lRC+pieRxhF9aDyVhNPmLfYGXjsRxqsja9SuWHjEHxJ7kN/Kv
         mN2j4e9dWVYNJzrl7j2OdFDcbw9jRBSbak/6cGrDSLbZ9CNMPmLRlyk9vYCSPYO4STh3
         Wvts8S5X1TW2x2k0EDRS0fo6w9LhXr7+R7B7lytN2PYQO2GoU2AvC9ALgWtCGPuND+x7
         80yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455359; x=1797060159;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C30BTXXuqktFcdlCOqVxVLCZYaqkdSJxaMH6xWAz1+E=;
        b=P+L83j0vZEFuMNjGIM/UpV0FABvCMtOnmzRHnKMc1LbNe7F7mYE5WLPGau5+jt+R6S
         HG8FbsaRVkZsZSt01q/PBQgTpJUqTaaXO99DI+tYr3yVmSP/CSlVn8s+TGolL0kesMeb
         E43IUC4byUTxqTl5il4DvrEoMetaKiSXY5ZugR5GThM0xAnkwnWwN7oaj8qNRZbyMJ27
         VlP/Gkx6M7wy4A97lSbb20MDkw8XF001/G5DSfknDLSLx2gNQ5jKDIXuPSy9ocK8ACc3
         gtwaNf5sYuG56au6Vyy4ItFXTGS5A4UtCtKXAPkw8y55pevBbMyQOjYcYWGKQHfBbM+l
         sQhw==
X-Forwarded-Encrypted: i=1; AL+hErGqE28mrp9H/jw844tDhRK0m/GD3NGO8Q9KX/detRAw/1iw7S7MQGsHz0iL250BZuKCxBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYAK2nc4W6baoTimCsagY56ZOiwE5imkY9SnMv3uX2o1duAfFl
	0YaxfypUV7PN8vc5rjBSwiDThEQVrOOfqxa+4f3BTlin41aAidsxoYSb
X-Gm-Gg: AZFdTZcv/BuyE3oIIT6bMkQ4f+ZJBX6gz+BoIjhbAFFnaEd+xcXk6HKGTzQREAXC9TF
	cPwlBnA5Jf3wI4prBVeHak799BxPTxtIdqfiM50QGN9pJtBzZK+O9UMkUDeleIUW2jEDyc2tupz
	rnttYRPDKJlmffakk1lbim6ywRpbkkb2+8+n0ySx7ll6VS+oV+f1lxHTQsrWnaBbzfsRuFs81FP
	8KV52U8DiJO9JnPb598fESZVe9zfPyAJI6N3YCJCHwe4qji9DlhhIbw4WQZVNXT+Obnithx14+/
	9aZUSTSs8rLn/jNz7AQhJ8R/ShqWN68zztHtqUsYN3exbeMYP04hoYsIvqlopsPZA2ke9b6mbIE
	7/IPmaOyUhkX13uwCCs2KKhB1B2AeTUpnKUWYexoY94YzEUxovf8Zc039cEfDpnBKgjPUuY5Q0u
	NuEwsbVbzYYyqpykfgaqxnvAvOMEFGa8GM67zjiLNxZO5VSKkXq54IdF8aFbs4zeMFC8w+fjPOJ
	3rwaOhXYs9HOT2QVvx6mSKvIF574Aqa8oDqkF8rC6xsQuhMhQ3jKoHuA0FPSKHWyhpgHar87H8P
	yTjF6Nfs+R+JOVDFr1eFreTGc8CiMJ1UHdPku02opCZ+q4kwt8fnRauv7Ec6sPMF2ycCGMFPYCo
	Uz0Dn4yD6yagqNddL//uGVIQCZSVNdMKjFsc=
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr4000812a91.7.1796455358528;
        Fri, 04 Dec 2026 23:22:38 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm12861550a91.2.2026.12.04.23.22.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:22:38 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:22:37 +0000
Message-Id: <DNCM9Y5L54DA.1I381KX1BX8JY@gmail.com>
Cc: <rostedt@goodmis.org>, <mhiramat@kernel.org>,
 <mathieu.desnoyers@efficios.com>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <martin.lau@linux.dev>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <song@kernel.org>, <yonghong.song@linux.dev>,
 <jolsa@kernel.org>, <kpsingh@kernel.org>, <matt@bobrowski.net>,
 <ihor.solodrai@linux.dev>, <emil@etsalapatis.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Take the RCU lock inside the raw_tp recursion
 guard
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
References: <20261130151752.1529419-1-rhkrqnwk98@gmail.com>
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

On Mon, Nov 30, 2026 at 07:17 AM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> Fixes: f7d327654b88 ("bpf: Have __bpf_trace_run() use rcu_read_lock_dont_migrate()")

That was my diff, sorry.
Things have changed in bpf-next. I don't think we need this anymore.
Pls prove me wrong.

pw-bot: cr
