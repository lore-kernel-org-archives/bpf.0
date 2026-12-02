Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219421;
	b=4W0DkabhYECURyMUUdPUpX0nwuld1fZz9gommcq/skFjrTK24a8jX3aN+4nq3/ItKlNa
	 g5YQ9Tu+pK561+cOIaNxhu9T2+wruUDDWgh/wKQrh8rbulBu2gtdRfP3ByZQt35cw4C/J
	 +IQ4lA29bfn4a6KZI42c0zUu/G5ctRkQGOAEcBrCxEEtjXren9NhAOlN3g6wqWENR6Fac
	 in33aYU0iuic5GsjOOqLiRdBFHzbIU05sjMzTVv7Kjz3yzokSTgou8T7ZtuIwypN4ywGp
	 fV9umyETZRaQgb9zTQeWXUNl4LHRpLZn+sDzZ1e1iSduszDpTB3AiXr3IzoYsQHjV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219421;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+1qPVwevkKqqrJUuyMZEm7UWW7lY1/BKWIW/OybsRaI=;
	b=K3OdEkxm8aEdCNrv9Lr8yOovMLfKNcyKXyYynpbKf6Iv/ehFmfBJpEnKHl19CEQ/yRY4
	 CqkT16xDgJrNCkU/M0odxXlKVzAnEw+oYehlxIvwL8YifJDDNvTOjR0CTtl4ILdtcAN6A
	 MN9869gVlnRs7t7wpULZCU4Qw32SOiHTqAqApVb8Qv/OTkMwn3NtmNPZCGkcNj4mSNda0
	 O3Q66sEBsvhXT/8q/5hpbXaXH7qQmlkfLQH2XYQvuLxHBNdk8FYw1pUgBCAp+nrC6Id/4
	 /0ITSBtItO87kgQYR21PMeQA5+3rt2FOCisQjFZOSWFWqiZMKG5YfNN5a3ArIwJvMhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV+oIVJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE228606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 13:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV+oIVJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABF91F0089B;
	Wed,  2 Dec 2026 13:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219420;
	bh=+1qPVwevkKqqrJUuyMZEm7UWW7lY1/BKWIW/OybsRaI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YV+oIVJ529Gv7c4lf6sEvaPF4aVPiGzCi7pTc5Brl/I1ug1nmVkRjUO8XVdy0fov9
	 8VCvTZGPEikJpZnrvennSS2jAoLjzhm7s6gA9J1PhIKCG/+ul37+zKaGymJmA4CSe1
	 D0Ia+Ojax3qN5SWfIx7N4uvkg/gpp+tnrrelr55hIvDSU+kRoUXwFLp9mQeX1+jDtg
	 wHa7JhShQRnKzrK5aqJJjq1fClUg8YlYweEqDAAK6FtObtSzxsqAuYecDSWj39TmCh
	 OV2JyvckB7UVO0PFWUMnI9CGtjbGMHhBe6/v3wU73xuYFk4Tgjwz83DStrzsJ9dlG4
	 fc+rb9aDl70bg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8B83808235;
	Wed,  2 Dec 2026 13:50:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next v1 00/73] Cancellations
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179621941950.1472040.12024139196050148812.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 13:50:19 +0000
References: <cover.1796099737.git.memxor@gmail.com>
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, kkd@meta.com, kernel-team@meta.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue,  1 Dec 2026 05:38:27 +0100 you wrote:
> The BPF runtime today uses a mix of static analysis and bespoke runtime
> checks to guarantee safety while reducing proof obligations for BPF
> programs, in order to permit more flexibility. Often, the runtime
> encounters cases where the program has entered an error state, and
> continuing it is futile. Examples of such instances include a loop runs
> past its time slice, a recursion gets too deep, an access to arena
> faults, or the program calls bpf_throw().
> 
> [...]

Here is the summary with links:
  - [bpf-next,v1,01/73] bpf: Refuse a program that is too large for bpf_prog->pages
    https://git.kernel.org/bpf/bpf-next/c/df50ef8ba225
  - [bpf-next,v1,02/73] bpf: Require CAP_PERFMON for unwind_exit and unwind_goto
    https://git.kernel.org/bpf/bpf-next/c/ad39408cbd4e
  - [bpf-next,v1,03/73] bpf: Reject bpf_percpu_obj_drop() of a type with special fields
    https://git.kernel.org/bpf/bpf-next/c/3425a6d830fb
  - [bpf-next,v1,04/73] bpf: Drop the edge after bpf_throw() from the control flow graph
    https://git.kernel.org/bpf/bpf-next/c/da3dd714b44b
  - [bpf-next,v1,05/73] bpf: Let a helper call its callback with an unwind label
    https://git.kernel.org/bpf/bpf-next/c/b75ba6758ed0
  - [bpf-next,v1,06/73] bpf, x86, arm64: Add landings that redo what follows a helper call
    https://git.kernel.org/bpf/bpf-next/c/34e6e7ef5cbc
  - [bpf-next,v1,07/73] bpf: Let a callback unwind out of a helper that has an unwind label
    https://git.kernel.org/bpf/bpf-next/c/cb445a6eedb6
  - [bpf-next,v1,08/73] bpf: Let the inlined bpf_loop pass on a callback that unwinds
    https://git.kernel.org/bpf/bpf-next/c/ebc465acc637
  - [bpf-next,v1,09/73] bpf: Give the helpers that call a callback an unwind label
    https://git.kernel.org/bpf/bpf-next/c/70a298bb1316
  - [bpf-next,v1,10/73] bpf: Let the comparator of bpf_rbtree_add unwind
    https://git.kernel.org/bpf/bpf-next/c/f2f39f781850
  - [bpf-next,v1,11/73] bpf: Let a state leave its frame at may_goto without an exit insn
    https://git.kernel.org/bpf/bpf-next/c/1672958500c7
  - [bpf-next,v1,12/73] bpf: Choose what a cancelled program returns by its type
    https://git.kernel.org/bpf/bpf-next/c/a0f4d313b517
  - [bpf-next,v1,13/73] bpf: Emit landing pads that leave RCU sections
    https://git.kernel.org/bpf/bpf-next/c/e9f9a2e203ae
  - [bpf-next,v1,14/73] bpf: Release locks and irq flags in landing pads
    https://git.kernel.org/bpf/bpf-next/c/3d03e57c0ab6
  - [bpf-next,v1,15/73] bpf: Add unwind_goto after calls of subprogs
    https://git.kernel.org/bpf/bpf-next/c/527c7c110727
  - [bpf-next,v1,16/73] bpf: Let the kernel cancel a program in a global subprog
    https://git.kernel.org/bpf/bpf-next/c/782f1b24ba78
  - [bpf-next,v1,17/73] bpf: Release references in landing pads
    https://git.kernel.org/bpf/bpf-next/c/638a76e8a67b
  - [bpf-next,v1,18/73] bpf: Release iterators and dynptrs in landing pads
    https://git.kernel.org/bpf/bpf-next/c/d8ce9b3b2a37
  - [bpf-next,v1,19/73] bpf: Check pointers for NULL in landing pads
    https://git.kernel.org/bpf/bpf-next/c/8f0747f52d9e
  - [bpf-next,v1,20/73] bpf: Let the kernel cancel a frame that holds references
    https://git.kernel.org/bpf/bpf-next/c/ad3abfdd038d
  - [bpf-next,v1,21/73] bpf: Add unwind_goto after helpers with a callback
    https://git.kernel.org/bpf/bpf-next/c/a97c59e18483
  - [bpf-next,v1,22/73] bpf: Let a may_goto that the verifier adds go to its landing pad only
    https://git.kernel.org/bpf/bpf-next/c/45b176498507
  - [bpf-next,v1,23/73] bpf: Record why a callee is cancelled when its call gets no landing pad
    https://git.kernel.org/bpf/bpf-next/c/3cb2e97f646c
  - [bpf-next,v1,24/73] bpf: Record what each call acquires and releases
    https://git.kernel.org/bpf/bpf-next/c/8eeb5c69c729
  - [bpf-next,v1,25/73] bpf: Add hidden stack slots for landing pads
    https://git.kernel.org/bpf/bpf-next/c/ece501f18050
  - [bpf-next,v1,26/73] bpf: Use hidden slots for a pointer that has no location at a site
    https://git.kernel.org/bpf/bpf-next/c/8a6c3a8f578e
  - [bpf-next,v1,27/73] bpf: Restore the sections of the call when a frame is cancelled
    https://git.kernel.org/bpf/bpf-next/c/9b87e66fb540
  - [bpf-next,v1,28/73] bpf: Let hidden slots follow what a subprog does for its caller
    https://git.kernel.org/bpf/bpf-next/c/61b90f8c27ec
  - [bpf-next,v1,29/73] bpf: Let a callee hold a reference that its call hands over
    https://git.kernel.org/bpf/bpf-next/c/25ca26824d3d
  - [bpf-next,v1,30/73] bpf: Let a call clear the hidden slot of what its callee releases
    https://git.kernel.org/bpf/bpf-next/c/5b7cc9d05c8d
  - [bpf-next,v1,31/73] bpf: Give a callee a hidden slot for the reference that it is handed
    https://git.kernel.org/bpf/bpf-next/c/849bdc7423be
  - [bpf-next,v1,32/73] bpf: Give unwind_goto a 32 bit offset and prepare it for arena accesses
    https://git.kernel.org/bpf/bpf-next/c/65daaff4328f
  - [bpf-next,v1,33/73] bpf, x86: Go to the landing pad when an access to arena faults
    https://git.kernel.org/bpf/bpf-next/c/eab972d2033e
  - [bpf-next,v1,34/73] bpf, arm64: Go to the landing pad when an access to arena faults
    https://git.kernel.org/bpf/bpf-next/c/8708a0bdeb25
  - [bpf-next,v1,35/73] bpf: Let a register be the location of a lock in a global variable
    https://git.kernel.org/bpf/bpf-next/c/ef8200b08a70
  - [bpf-next,v1,36/73] bpf: Cancel a program at a fault in arena
    https://git.kernel.org/bpf/bpf-next/c/e1e72c9051ca
  - [bpf-next,v1,37/73] bpf: Share one landing pad among accesses to arena where nothing is held
    https://git.kernel.org/bpf/bpf-next/c/e8732dace69f
  - [bpf-next,v1,38/73] bpf: Keep R0, R6-R9 and the stack live at a call of bpf_throw()
    https://git.kernel.org/bpf/bpf-next/c/c2bb3f9b0bd5
  - [bpf-next,v1,39/73] bpf: Refuse freplace on a function that can unwind
    https://git.kernel.org/bpf/bpf-next/c/ea1cf56c9174
  - [bpf-next,v1,40/73] bpf: Let landing pads pass on the value of unwind_exit
    https://git.kernel.org/bpf/bpf-next/c/e935c59c3ff1
  - [bpf-next,v1,41/73] bpf: Keep a reference of the caller that a function finds NULL
    https://git.kernel.org/bpf/bpf-next/c/e6f77917ca8b
  - [bpf-next,v1,42/73] bpf: Make bpf_throw() cancel the program through landing pads
    https://git.kernel.org/bpf/bpf-next/c/af5311c370d8
  - [bpf-next,v1,43/73] bpf, x86: Remove the exception boundary
    https://git.kernel.org/bpf/bpf-next/c/e0d2f33cfd08
  - [bpf-next,v1,44/73] bpf, arm64: Remove the exception boundary
    https://git.kernel.org/bpf/bpf-next/c/98b854f73cf8
  - [bpf-next,v1,45/73] s390/bpf: Remove the exception boundary
    https://git.kernel.org/bpf/bpf-next/c/8c5c90ce5d5a
  - [bpf-next,v1,46/73] powerpc64/bpf: Remove the exception boundary
    https://git.kernel.org/bpf/bpf-next/c/7233c762573c
  - [bpf-next,v1,47/73] bpf: Remove the stack walk of bpf_throw()
    https://git.kernel.org/bpf/bpf-next/c/0af9879da4c0
  - [bpf-next,v1,48/73] bpf: Find at a site that a frame holds more than a landing pad releases
    https://git.kernel.org/bpf/bpf-next/c/1ca549a0e11c
  - [bpf-next,v1,49/73] bpf: Cancel the program when the time of its own may_goto is up
    https://git.kernel.org/bpf/bpf-next/c/16a4ef70ff73
  - [bpf-next,v1,50/73] bpf: Reject a program that has no landing pad for a fault in arena
    https://git.kernel.org/bpf/bpf-next/c/c308731016f7
  - [bpf-next,v1,51/73] bpf: Log why a call is a site and which functions cannot be cancelled
    https://git.kernel.org/bpf/bpf-next/c/06fee2f8f7ce
  - [bpf-next,v1,52/73] bpf: Add cancel_goto and cancel_exit, which only the verifier emits
    https://git.kernel.org/bpf/bpf-next/c/e922d39d6755
  - [bpf-next,v1,53/73] bpf: Give the unwind label of a helper a second way in
    https://git.kernel.org/bpf/bpf-next/c/d7e42074aa3e
  - [bpf-next,v1,54/73] bpf, x86: Put the landing of unwind_goto after the function
    https://git.kernel.org/bpf/bpf-next/c/cb108ce146ac
  - [bpf-next,v1,55/73] bpf, x86: Return to cancel_goto at cancel_exit
    https://git.kernel.org/bpf/bpf-next/c/0fa6c08e7b74
  - [bpf-next,v1,56/73] bpf, arm64: Return to cancel_goto at cancel_exit
    https://git.kernel.org/bpf/bpf-next/c/42b5ac1cf8ed
  - [bpf-next,v1,57/73] bpf: Use cancel_exit to leave a frame that the kernel cancels
    https://git.kernel.org/bpf/bpf-next/c/dff82cb24ee4
  - [bpf-next,v1,58/73] bpf: Check that a helper whose callback may unwind has an unwind label
    https://git.kernel.org/bpf/bpf-next/c/6e2b51cb4ccf
  - [bpf-next,v1,59/73] bpf: Find the landing pads of a program that can only clean up
    (no matching commit)
  - [bpf-next,v1,60/73] bpf: Don't let hidden stack words turn on the private stack
    https://git.kernel.org/bpf/bpf-next/c/e30dc479a150
  - [bpf-next,v1,61/73] bpf: Add a landing pad per site for frames that are cancelled already
    (no matching commit)
  - [bpf-next,v1,62/73] bpf: Verify a cleanup pad for a frame that is cancelled
    (no matching commit)
  - [bpf-next,v1,63/73] bpf: Reject a program whose cleanup pad a cancellation cannot enter
    (no matching commit)
  - [bpf-next,v1,64/73] bpf: Find the code that a cleanup pad can reach
    (no matching commit)
  - [bpf-next,v1,65/73] bpf: Emit the stub, the entry and the remainder of a cleanup pad
    (no matching commit)
  - [bpf-next,v1,66/73] bpf: Let the entry of a cleanup pad save the pointers of the frame
    (no matching commit)
  - [bpf-next,v1,67/73] bpf: Run the cleanup pads of a program when the kernel cancels it
    (no matching commit)
  - [bpf-next,v1,68/73] bpf: End the path at a call of a global subprog that never returns
    (no matching commit)
  - [bpf-next,v1,69/73] bpf: Tell struct_ops when a program was cancelled
    https://git.kernel.org/bpf/bpf-next/c/a45322f9fdc0
  - [bpf-next,v1,70/73] bpf: Tell struct_ops when cancel_exit returns to the kernel
    https://git.kernel.org/bpf/bpf-next/c/185b2973ff6c
  - [bpf-next,v1,71/73] bpf: Let a struct_ops say what a cancelled program returns
    https://git.kernel.org/bpf/bpf-next/c/8a8910aa6ccf
  - [bpf-next,v1,72/73] bpf: Give cancelled tcp_congestion_ops programs values that TCP can take
    https://git.kernel.org/bpf/bpf-next/c/977ca2590272
  - [bpf-next,v1,73/73] sched_ext: Treat a cancelled program as a scheduler error
    https://git.kernel.org/bpf/bpf-next/c/3eaace4bd1ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


