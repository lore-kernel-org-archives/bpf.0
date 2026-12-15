Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352177;
	b=Ip1APBGc7WJu/4yU53r0AubNm4ooW5CNfghXGvevGv9wOvzxLZrGz4pLIML503IBk/rM
	 d1YxEJMrk6/VUC+y0MrOTrBdSzgY1Gmf3GYVaEqaeSWQPmt7GZEkIkYaF3UDJ0iZURLNd
	 J1emB3PN8TSUMFfeMKSToJ0vlQ6q7plhMAXXU/TpcFINnnstFfIhK+lE9R8h5fmC/OncI
	 z2wZFq7xvown7+/Qfkel1Bq1b2L2sIPWzd4LcNRnaP+C1wLuCuaHkusQ7G5bnJ0dzBItn
	 rrDcMzn7hWdVqwJYzB3/3ztKHPlEl7znNuIw2ieet0bc+yiATRLcpEWbfGA/wjlc/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
	b=aIP+YUb7Le2wIg6Rec0XL/7ejt42/4rByzQaW2fkAQGHY5YIfWEvogwRPEJsybG0WcSo
	 hiVvgeL3nITSQPteMmiSzcrGAna2cmlvlkQyNlxQjJNe06ZPJzfGu1mR6nY3asuN7tD4c
	 V57Qy0YoUhuZM/hm6Ys64fQkJ8yNbstLsQRkKg1jp31AsShOE5t/oX3ab4y+XyjXihkUu
	 EN6W/LwAUC+mGU+La3NdreR9+ccQ3qgVWczEGesRBIAZSBZg0PMgBBUPV6nQE3cq7NezZ
	 aBw3sqNgCZ5I+7P0lefHeScWtYCF7j76ALVoI3wwqKqPvP4WB0GGEHRXPyLp12Hr5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnQJcuNV;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A536606A321
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A536606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnQJcuNV
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db135ccd09so480473137.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352176; x=1797956976; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
        b=EnQJcuNVfG6hbwjzY5ER1PnS1d+Kvhkft7G+I8mET0Q0+1dHoe/5bO302excJwYlcG
         GjTarwt+C5mKqNcVmY90nJPP+BHj4PgkSePFpbEXl5LuZe7Gmai5dVjc3GGUJDFOatOo
         EUw/9LzH0uMoSE11703shCPu4mOdaS/vrZGY72DGFrFrVLz3QI11a/nH8m8ZCgVf8O+J
         XkhKRJ+bwQo1QHeIJ+GB7rZoUd6J6sYVdTxU36QuAj4QaV+KRNtyfyUAYQM2cJjOnitk
         kDGThr8ACTPMzTckrsnX//BK+CrVWcz0BW7hNsJiZGjSNng7PzXTkG1SEEM1fUuNd47d
         N1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352176; x=1797956976;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FZFWeZWWff4f2i9dy27LsZ1wP1jG9WSJCLTlkOdwI28=;
        b=RugMOnzg+FG/hnbLz1wGlcPQMt+w7tUU7CulUtx6G5nFa61oxwG+AkMdMpJJhsMtLK
         3dRqmbPRqqZX+JQKlf+sO/IRSDIwNrakScF4P6ct/rwGB1BD+1g1196gWnjOcGlXsNG4
         ufTX93N1ssROMookVZL/UBgF6lfhHSGyXyNpQFd5QphexhvbI3lZn69NulNNJXIdFkv8
         MlL1jECKI5oIms5PskKhNwUKBC49FtZAONS6vqmpHGJHqskOAcdqn+A0SZUP/clNPH+r
         oXITpzX0UyEmEyjcZS4PaJ4bDE8ekY4fRLnwXl/lRDhug1A6RsCrD2sdH5+0erBAtRj7
         gC+w==
X-Forwarded-Encrypted: i=1; AL+hErEcvzQUqMxWBny87h/hKrRmNlLDWjebfDIQLhVM3mGcbmNNag7fs3FAQgm4hQZlZnwjbXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3eJGrTvZ05gxcCMS4XwdfINLtoM1Xcf2dI7hd1il0q5mCE4Lz
	dHk/uR7khbVgJMpyMuiII4ZVTyT9EXseEek4GVDkUJZNKqop0/r9lv7h
X-Gm-Gg: AZFdTZfMBb6um1Pnlj8HLfVz3agD/+8uCQX3QF+vu/6kJDhevGgrgDDxULbk8S6ZJyl
	VEx0nrlOLSd2qTFBLON9L/UPwcr/1jFmhYYkawBqDr3BQFMuTsmeVj3uWPdoJkYD+VWXfY3AEGn
	k7mafyvr2DYoTl5H7TQfcqREPOi4UI21aNcJrDdaeeIXdf9BMUWkdHhyj+oocBnevQz2NWs/kyI
	tG/45JeLy5MQGOyoyjgJvfCu9T9WPUXqUYuVJNVp5cNyx8RVUdOHvCGjxXJKsiUbkiORgZHKo0h
	/N+vrTmGlch9Ruqw63AtDMqcM+A/Qcx7ZxxfV6FQFBTDT8F3WEU84wfwm/0RDzabq1o1K6lHra8
	wv8H+Pm0qIB+906RKiFZw2jm7vdMY647tNnGYOOI5mmk3LSAa7LvqN97g6cMisjuGc1ojEQw0uI
	TQmVtzRzBpYxcSf24PBwne/bMufIHd8OS43Aul7j38fSdvGernUaYc/MOM7dpR+nO/vH+GTB1Ch
	jIxj2UgrBHC2Kjo6Huay0V8EgOhE1QDVZQfNe9Ab1iBU2pLKMaeeVujc+Y5ld8GCZs/KP2cIfl2
	VMnSSEkowfooVgcunEe+cZndVTV4Zx3h2frISsdK36LJyZZvxEeev6KtKUKlx69JEIX7J/qlnV+
	7sonXp6mo7xTQj4EWAf8eb/7857RutgRjQwFlA0i4NLp6oGJQPiU5xvA=
X-Received: by 2002:a05:6102:149d:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7dbbf2efcc8mr1366977137.13.1797352175828;
        Tue, 15 Dec 2026 08:29:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc075fd2bsm801842137.3.2026.12.15.08.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:29:35 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 08:29:33 -0800
Message-Id: <DNLG65RTCVO5.297LIF1FAY5CI@gmail.com>
Cc: "Song Liu" <song@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Jann Horn" <jannh@google.com>, "Oleg
 Nesterov" <oleg@redhat.com>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 2/3] tracing/perf: Wait for a normal RCU
 grace period on kprobe unregister
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>, "Qiliang Yuan"
 <qiliang.yuan@linux.dev>
In-Reply-To: <20261215111402.7fa17921@gandalf.local.home>
References: <20261214-wip-bpf-detach-kprobe-gp-bn-v2-0-b14fc1b976d5@linux.dev> <20261214-wip-bpf-detach-kprobe-gp-bn-v2-2-b14fc1b976d5@linux.dev> <20261215111402.7fa17921@gandalf.local.home>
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

On Tue, Dec 15, 2026 at 11:14 AM Steven Rostedt <rostedt@goodmis.org> wrote:
> I wonder if a better solution is to allow batching of freeing perf events?

exactly.
kprobe_multi and uprobe_multi links do the batching already.

Qiliang,
sounds like bpftrace is still using old links?
Teach it to use _multi.

we don't need these patches.

pw-bot: cr
