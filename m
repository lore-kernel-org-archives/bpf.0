Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290292;
	b=AELPtUrAmAf29TFlKotFBBRgzmSMSIK4o+4n315qIEC/i5OBYRgDGFXJRs3ufD8QVXGt
	 LLQiKEZMM3BRXWkQ8xw6eB3O9fsvrgUEQNWkitaNwHbGMxnHWRQapRtF92a8/50bLzenf
	 xMPp/t4H0C0D8Dj5zQRaHBoEyRCxIrVXICSDBK01zXo7HqVWjhLXo5owdVKfHOBtB71pQ
	 JmE54XJ8smjgPpH8y3gGd4ppoE/MRMz72FZ8oujgdI/XKDoZo44tUVnURD4zd3OobdfwP
	 A5eNqWWqUaniWTwaqwwL8ahWJ7S08p6/VffsY/n+0v5D8YMAwdJRbs6ILry94sv8Wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290292;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=beOfE+VYEH9K6E9onpur8dNTGowFX3QtaKCbNowoF4o=;
	b=hTxirAF2lCVBHSY30UlINSp5qlvQGrn3PLGot63ciFOp22FwuviybY7fez1zfy4EmdPz
	 0jfBVmOTZZPRszYawlV/feAFKOtpZXP4OuHwh2vA6n1EHHkBUPstT18qoIkupFou/D5yt
	 w0ep9RhaPhj3aqkCk1yN+wU8ZpdqYWqaAXIZpPtWd7uHc0Ox84rcQdRsAxt4WcgGUhBP1
	 bb7SdL5Ept6w4W8HK8ynlzMMwgBgrbHqzrXrSvwWy9TQEDKnPQNb3pYsJqVfoT8keE68e
	 V/BRpZ2QwdWeVUb7Q3VBg1IsjpGRj9hm08j2Pl0bSSu6QgF7xZneUh/KdpzWXICkcUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/DRDLTF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB499606A31D;
	Mon, 14 Dec 2026 23:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/DRDLTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C888E1F00936;
	Mon, 14 Dec 2026 23:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290291;
	bh=beOfE+VYEH9K6E9onpur8dNTGowFX3QtaKCbNowoF4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O/DRDLTFV8rJrtgBwntUU+CoWQex3zgLeIb/QP62n7stOYkG/R5XspR4W7F2I8HNh
	 OJljT+CEB485u0pywf5kICX63tsK/yN17fHDZSvQ3sWQ/Kx04/oMqNVH2CGWH1TPVP
	 vV5oxcKSO/X+RgG+rMrtG4vKiQ0zmduRBfhqzdcBcTP0iTGuAG9OxypjEw4Ct7mF+q
	 4BmAT3inppEVppuhyJxRdrx3Qa2/RvuzOQr8IdqwLp1+e5NT70CrVCdbd8akL66obR
	 Qn9LtikjTBfX5fpSiNePpBRJAyvI+S94VXaKUJJ5wOHTNgFSmSLzlqmu88qCSD72Rd
	 Zow7Tzv+g92NQ==
Date: Tue, 15 Dec 2026 00:18:05 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261215-decken-erzwingen-schmolzen-924408a3e1da@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>

On Tue, Dec 15, 2026 at 12:13:32AM +0100, Christian Brauner wrote:
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> > 
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
> 
> I already fixed that. This is part of my ongoing big exec_update_lock
> rework in https://patch.msgid.link/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org
> You're Cced there as well afaict. In any case, after my pull request for
> v7.5 land and the exec_update_lock work linked above lands for v7.6
> nothing holds exec_update_lock over anything anymore that involves page
> faults or other unbounded fs work such as closing or revalidation of
> files. I can also pick it for v7.6 up to you.

Oh, forgot:

> >  - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
> > hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
> > wraps security_setselfattr() in the mutex "just as
> > proc_pid_attr_write() already does". But security_setselfattr() does
> > memdup_user() internally, while proc_pid_attr_write() copies before
> > taking the mutex. So the locking was copied but not the order. This is
> > exactly the "people keep reintroducing these" problem.

That's a whole different beast. Basically we still hold cred_guard_mutex
for ptrace around all of exec. It is the worst offender of all locks
that exist in the kernel. It basically spleeps completely unbounded over
everything including closing of files. It's not salvagable short of
removing it and it has deadlocks with ptrace(). But the fact that it got
new users is a cardinal sin.
