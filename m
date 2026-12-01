Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102762;
	b=yGBvGeU5KCQjz5IgpZjQOguW+En35+daKxyvu49roLoWWI2H4Wasbd39/u3UobsO/U91
	 dtHhGtj1wslugETlRtfdI08D+09q9bNh29gXLJut0z7Ejn+YbKjkbH42zLfNqJsvyFxpo
	 USFz3mNADmCX6rMsmnCBgJF1RKbifp/LX9kZ2YKqLOrLhJVYp1JfjGMa6fGLZd0kxgsEG
	 JJ1xTCGZCElNs7W3ufdFGdBnmnoF8BQ8SFtiLcT3hp0/VueNeWasrRG/1OgFt5KBIWBIJ
	 yboSWukBH6lczdBuXLURHTv+mJO5Ee4tmGm17a85GNg0cYI3OPSlIWFCWghzORmSjZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102762;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=cz4gOiSzCsKNiRpRKa+f58QlBOjcdLCkoUpEGotHae4=;
	b=gLCeYeCd4F3ofnkOI9m6zgJ3hC/y0ZUzblr6NtWzfT9j449Lsqhh2tnGnhPhn0FdjSS+
	 p4rys51glan7yGkktJ59lhdL1KMf19UoIN9z4ug1vr3RSe8nsuak1c4c6XJ7auuHKP8OM
	 Rfz0OW0HK9uL5VxwgZwCAp/nGR42eP1fnQv2LT79dj+fySeQqsdL/4qLPkUp4E2ezKFl7
	 0h+ZGwgBVJiENU5vXWGKxSelfGWNSwEJNCAIKd6lovITsV+CA6Pm1kCDUz5r+OCbIwGWE
	 Awi/FWOMEb0l0wM1oviuhZEuItYOoQuHn2jd4fEcTU36wcBX81ZuNyg2vyB6OodIwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPppLAGd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2826606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPppLAGd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF411F00893;
	Tue,  1 Dec 2026 05:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102762;
	bh=cz4gOiSzCsKNiRpRKa+f58QlBOjcdLCkoUpEGotHae4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=kPppLAGdLRmZ3WNE/xfszRoxCjP19OS7q3buH81PwX/28fCQKPhjlRDReOAw1VCSO
	 nG8bWyRq6Mk19s39ULxlT72jMhgdlSgNwL0soH1MV1iFbF0ZKuLlG7EqYyGLYoPJXj
	 PDXpuIWaTuroHVs9FxikQyR12GU8H9BBjrbTUkXfs0aQPC+rSABgEm0wQsBAf+Iz2t
	 i6haVfAfI+718QZ1aURLY97vstICH/w44K2J/JeSmaaBovfXMPXGnyfBYj/EEw+iww
	 IHVX1qOJN145PvY9UUMhFz/IDsFcno0gVY34NJahpUkic8LtHtvhDjSoHsaSQQsbo0
	 CdtNlUqQPe90A==
Content-Type: multipart/mixed; boundary="===============4527937720936982908=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <4862bfec2582c838f9c587b9653763017e97a35304f146ad4251f69feecf3505@mail.kernel.org>
In-Reply-To: <2907dc24ce96eb35a94b4d43a2b89928b3284905.1796099738.git.memxor@gmail.com>
References: <2907dc24ce96eb35a94b4d43a2b89928b3284905.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 58/73] bpf: Check that a helper whose callback may unwind has an unwind label
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:26:01 +0000 (UTC)

--===============4527937720936982908==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Check that a helper whose callback may unwind has an unwind label

TL;DR: Commit message only: the quoted "verifier bug" log line omits the
appended condition suffix and the possible WARN_ONCE splat.

>     bpf: Check that a helper whose callback may unwind has an unwind label
>
>     Currently the verifier knows which helpers and kfuncs have an unwind
>     label from two lists that are kept by hand, helper_has_cb_pad() and
>     kfunc_has_cb_pad(), and it takes every map_for_each_callback() op to have
>     one. Nothing checks the lists against the functions.
>     A function that is in a list and has no unwind label is not noticed at
>     run time. unwind_exit or cancel_exit of its callback looks up a return
>     address in the text of the kernel and finds no exception table entry.
>     That is no error for the lookup, because a frame that the kernel called,
>     such as an async callback, has no entry either. So the callback returns
>     to its helper as if it had not unwound, the program continues, and
>     nothing warns.
>     Check when a program is loaded. Where the lists say that a call has an
>     unwind label, check_cb_pad() looks for an exception table entry of
>     bpf_call_cb() in the function that is called: the helper, the kfunc, and
>     for bpf_for_each_map_elem() also the op of the map. If there is none, the
>     load fails with a verifier bug. If bpf_find_vma() lost its label, the
>     message would be:
>       verifier bug: bpf_find_vma has no landing pad for its callback
>     The message says "landing pad" where it means the unwind label.
>     [ ... ]
>     Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

The commit message quotes the log line for a missing unwind label as:

  verifier bug: bpf_find_vma has no landing pad for its callback

check_cb_pad() reports through verifier_bug_if(), which appends the
stringified condition to the format:

  verifier_bug(env, fmt " (" #cond ")", ##args);

so the printed line would be:

  verifier bug: bpf_find_vma has no landing pad for its callback (!func_has_cb_pad(addr))

verifier_bug() also goes through BPF_WARN_ONCE(), which is WARN_ONCE() under
CONFIG_DEBUG_KERNEL.

Should the quoted message include the " (!func_has_cb_pad(addr))" suffix,
and mention the warning splat?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============4527937720936982908==--
