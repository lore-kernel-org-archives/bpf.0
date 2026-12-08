Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703179;
	b=euGzVUWpLiFr3sWTSpa127TGBX+OzdJLHRbkn5P5oQW12aAYSfQaoI9k8sBbPis8UiWp
	 qiDgw8VHNJZP46HjIAhut/w0DxBojY2hiwR6JehgFmpfj0+ZttidK+Vp+XpwVXNr/YScr
	 c0rVQRdESwXIfE+Cf/TKY6MrbzAwbS/GbQezY+vEleMIkYHBb0O7yASY0YsAi0BSO0SWa
	 JhTN9NtDy/9gtdIJk11PIz4x004BNF2seIMa4CD+E1MVcwdNzAVzIzi7BsX6uC9tlXdyC
	 vQs5x4lHN4vFlYYcOZTtHaJ9odG95LB6ipDa4aUr0XZUgH+2Lm4TubtP1JuP952BCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
	b=K1bwHUpnzAW8Ww+J2iY9oSdPyaxHiaPyEqAkh87mW6XW8C14Q3x4IeVdhU/s55LvH23u
	 vdR5i0KmpYz0p7lkHwQmdxxBjJr1HJW0Qr3oU5QsPtN2fj/cQfs+uAocVofSao/u1YLsW
	 zDa6XDExGHIuV+LBDtRXv6eeEIMYwD33kdtaI6Y1s8cTSkXciD0pipNquw+4OwwNJlE1D
	 4K5tOlSuzepP4m+AKuuZVaRM8jeglzdLXAEo4qFEM4vNN+cczmQ488tUCxtcNwOHPC54D
	 075DFCEygwVSjg6Ip/e8DlS7SuFQmA+WZeTn8eUOm1/6pkZ4jK/OYjxQE+F5oWic97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL3o2mzf;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9DB606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL3o2mzf
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so436726a91.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703178; x=1797307978; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=GL3o2mzfkW9079DmQ1s7V0VVDPnmUj1qp+79y7au9JYi2CnKxSajZt3/GwBP+C1r2I
         u+106DR850zDVIir9SsO/aRvl9PaSikwl7w/VJdDNklk+HI7nsMFZ9Fqjl1OPbRjgEb5
         +nkKvrIyJk4m+il/ikJKLxF02poY05Lk8HPgAjEoUGn4e75Si3exeAHx7FagWNXQulRP
         ZIX44Y88ePrxaU6uJgeKV/heXE5QMRr6IHgZkhwqFpcku0ymobcSlJb88S+KjDtixKXx
         f3JHr8/QNH7SosqjeXrVfC1p1uJ7CEtgaHvcNbM44Otvi2yAaT1zfZ6OaLFyx7n2hZWy
         +t4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703178; x=1797307978;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=Q7Z4W/cH9j/M1lWf61cKcCa+H/ZckJewz+TNdoNKafuRXMD7pomRjzrnh5G7S7gxS1
         7sBqEq68sWirUtChXA9iwykO78VcKEOj4onI88t5TfeSbDHD2Fj1SGPPCgqQiVOPsZUC
         O5LqCr8QtSc0PJNUK4+jTo9PP2dS95duIeOP9nOqsdfeT/F0oH3I64G8BBsyOpkwPh9V
         T9X7brEUM3RoEn3dFxWO70bUXryEyVmgc7IUkzsgateXpV2Ujg1e2LxLlkVyvawfxUce
         gfTk7RTkhwrplaP0CxNDdW0/51wNLcZlM6rkVSogC3B0mclaxVPBWrYmApo/b6Cl3rmw
         hZRA==
X-Forwarded-Encrypted: i=1; AL+hErEo1J0UluKIJB/5Ul6xcBhwq4zrnC0x9O5JMaor+n63UHL73LkWCv7Et6oGfIk6/mX2fdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1iUfUIU3JW+YLPDBW3E2WwNJtUpG6b+dBlX5ywhXRhIsjiI3A
	ABi5ZbSyx7h4k7g6TCHj+uQXyL1dOkqGgF26/BurzPBLPG7///879gRI
X-Gm-Gg: AZFdTZejxm1yP71mXWw3a5HyiA5O+olbU8bFI+S/tV23IJNFD7wZbn7r41+766MwFZn
	U7FvesMp3jZw0jwxGfiRSouhn7ZhNjAmgqjzN2Iux6CaerMkaO2A+wbBcjWrilKmp1xf4RmYjnY
	uT5L4VTb1tQYQhLbg1JIGx/S/bMbZ3jMcB01qAKdy6pRaXw7vqxDZ9y0wpd7p0q0m6fpSIFUBD8
	eg5haC58GKTRPujbh+RgWZ/bENIYieNmcBdGD2WPyz4/sN8Ti7JNS0SDlzILNgq6r0KSquHsGGp
	SKqoBFIonfC6bNUR9MEK6pjxN7gTm+AQYDQ5J1zoG6Kbovz1Z3FrlpiNkyirqicx8pOTwzJlPUg
	6bL6B9RFOBwrum2ODA4vbmE7k7ZwTVRcde/z/F8d5KjlDCRZCfKZ+TAdZ5vXuwLCM0SuSN/Mutt
	C+14Is85t2tRgPO7tkorI7UBFivkrPjrnheY6WK6j5AHBsAeqK76VF1tfR+bDgruvn5PTU5RqNl
	Q52pSCGlgF+JLui2ycl+kOc5+5TEb511Smx78rS54Onvih3pHauL2UMFcKChOwZmHFWCn5Cx+0z
	8XrrzTQddV+k7A9hWBhJnb16TR7dRDtbwAnPhBfDNqpTSOOI1mdW+ACxii9tC7VvQ/1ZPN3Sdtn
	mZ5nZ4+R6CNIrYJSPe075Pcebb4Dnf8Ip7qk=
X-Received: by 2002:a17:90b:1cc8:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b84bd6303amr987001a91.7.1796703177816;
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm4970869b3a.25.2026.12.07.20.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:12:56 +0000
Message-Id: <DNF24CNPGA30.LTQN77LZBKR6@gmail.com>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group
 leader
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <akpm@linux-foundation.org>,
 <peterz@infradead.org>, <mingo@redhat.com>, <kees@kernel.org>,
 <tj@kernel.org>, <bsingharora@gmail.com>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <jason.wessel@windriver.com>,
 <danielt@kernel.org>, <dianders@chromium.org>,
 <kgdb-bugreport@lists.sourceforge.net>, <sched-ext@lists.linux.dev>,
 <linux-mm@kvack.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207210718.14861-7-mason@kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>

On Mon Dec 7, 2026 at 9:46 PM UTC, Chris Mason wrote:
> +/**
> + * bpf_task_from_pid_rcu - Find a struct task_struct from its pid by loo=
king it
> + * up in the root pid namespace idr. This takes no reference, so the tas=
k is
> + * only valid until the end of the program's RCU read-side critical sect=
ion.
> + * @pid: The pid of the task being looked up.
> + *
> + * Programs can only read through a task's real_parent, parent and group=
_leader.
> + * With this function, they can also pass these tasks to kfuncs and help=
ers. For
> + * example, this checks a task's process and all parents of it::
> + *
> + *	t =3D bpf_task_from_pid_rcu(task->tgid) ?: task;
> + *	bpf_repeat(100) {

this such an old bpf code style :(

> + *		if (!t->pid)
> + *			break;
> + *		p =3D bpf_task_from_pid_rcu(t->tgid);
> + *		if (p)
> + *			check(p);
> + *		t =3D t->real_parent;
> + *	}
> + */
> +__bpf_kfunc struct task_struct *bpf_task_from_pid_rcu(s32 pid)
> +{
> +	/* For lockdep. The program is in an RCU section already. */
> +	guard(rcu)();
> +	return find_task_by_pid_ns(pid, &init_pid_ns);

and with ...

> -	real_parent =3D task->real_parent;
> +	real_parent =3D bpf_task_from_pid_rcu(task->real_parent->tgid);

This is not equivalent.
This would be better:
__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
{
        guard(rcu)();
        return pid_alive(p) ? rcu_dereference(p->real_parent) : NULL;
}

> +/* These can point to freed tasks, so programs can only read through the=
m. */
> +static const char * const untrusted_task_ptrs[] =3D {
> +	"real_parent",
> +	"parent",
> +	"group_leader",
> +};
> +
>  static bool type_is_rcu(struct bpf_verifier_env *env,
>  			struct bpf_reg_state *reg,
>  			const char *field_name, u32 btf_id)
> @@ -6665,6 +6670,17 @@ static bool type_is_trusted_or_null(struct bpf_ver=
ifier_env *env,
>  					  "__safe_trusted_or_null");
>  }
> =20
> +static bool is_untrusted_task_ptr(const struct btf *btf, const char *tna=
me,
> +				  const char *field_name, u32 btf_id)
> +{
> +	const struct btf_type *t =3D btf_type_by_id(btf, btf_id);
> +
> +	/* Compare names, as a module's BTF can have its own task_struct. */
> +	return !strcmp(tname, "task_struct") &&
> +	       !strcmp(btf_name_by_offset(btf, t->name_off), "task_struct") &&
> +	       match_string(untrusted_task_ptrs, ARRAY_SIZE(untrusted_task_ptrs=
), field_name) >=3D 0;
> +}

drop this part. it's only partially correct.
task->real_name deref will return legacy ptr_to_btf_id.
This is known separate issue. Above hunk doesn't close it.
There is separate effort to fix it.

pw-bot: cr
