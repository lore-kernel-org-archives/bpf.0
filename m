Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704600;
	b=ipp4Q1SNuDDHCL9Rs9Snf9HfxCAXAGFtTxxup9AERZTEo/YI1vxF2x++JnwFRZyiUawy
	 rWRsbvgroSll7g/rxq4BJ8PTDOPxBLHh+Vvcp/oGJoeo14FbDUORW8hdYT+NwFhyhB9IZ
	 gEOSCaC9iX7BnFNy2qqajlUzSbDPq2P+Fxn1KRIPaEemVisZsTnPkjtmwdLYMtYU2Go1b
	 WOjHbg5sgIf1bNdFCd4+TxiiDE2LD9udhapO/wfYcf9U30xdD54eO5pfBuzYNe+IH2ahP
	 FxspfVhKapUmu1NCY//WlTbihGvH+IUHGwa3jdswk/8zyer2+Tu4qaLYDV1+7rvkPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704600;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=VAkmIBjbFMZdcOiTSCVs4Y3qCfLwbWiD3D3v9xwRfw8=;
	b=V1x/kqoZR5qe4YVSYCJ4VEJmWWjVHmKbxF6KDu9y6FBRVJcWlQQ7McNBxVi88vPWaxe8
	 PEg+MWdOTt8LLE6N1GbwB2s4fUmDhBWuDTjKl+Iq6e9vWIb/diNXt7nMNNUh6J7G02URr
	 mqnzdZWBPLCpKAzXlogNLFDOh/VzuuzhwIpbOj1NjjalRjGvqecz4k1rs2JegGWefCl/r
	 w4elW/mWf+mtWdR1MeapufIr++OgobS7AAAvDSHhWwgJItLlsq+WqUH0gKOdAbHUB8v/q
	 ZkRfzFNGLiqtGjpGf3zc+oZXPvhWkBzmlvaJwa6O394RqyLr8GSHl6k0Qmwa1+Bfkbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldqhVU8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE0606A32F;
	Sat, 19 Dec 2026 18:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldqhVU8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0AD31F000DC;
	Sat, 19 Dec 2026 18:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704600;
	bh=VAkmIBjbFMZdcOiTSCVs4Y3qCfLwbWiD3D3v9xwRfw8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ldqhVU8rHtmjxR3MeO2VvfAPnsMIa694FA1/yn4DYtN6FsCt7s7+hlhG7x2mlxx5X
	 XrOVefQCouaZ51oF5+MjrB34IUmjWmzqI2k6LsL/vzZerGTQ5C7irx7YJEdvgLq2Wu
	 0ZMIUhsoS5O68iTzq0HdTVaK129T5ABrqGz9HoLdzyw6T62E7xCoTfizquvj4woPxx
	 aFp6wO85c6v+bQQyoVMYkmdWIC2jmhkkMVwD7GITAC3+bduh0+v1WK+NwfCYkBjPf6
	 Tw+sA93k5TkibvFhFZ5+//hFNc4x5kmCkRYvPmW5xIYMHqyqKORSKNKYBzqr3w9qF7
	 pju03JxXLPYhg==
Content-Type: multipart/mixed; boundary="===============7637820415209241244=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <952b97bdfebd22f18634b0c1625c05b53db9525c5744b39a71bdeba158fc0c9b@mail.kernel.org>
In-Reply-To: <20261219174615.3082633-1-m202672221@hust.edu.cn>
References: <20261219174615.3082633-1-m202672221@hust.edu.cn>
Subject: Re: [PATCH bpf-next v4 1/2] bpf: Free graph roots without taking the object lock
From: bot+bpf-ci@kernel.org
To: m202672221@hust.edu.cn,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat, 19 Dec 2026 18:23:18 +0000 (UTC)

--===============7637820415209241244==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Free graph roots without taking the object lock

TL;DR: Commit message only: the lockless drain depends on a3a81d247651, but
the Fixes: tag lets stable backports omit it, possibly causing list/rbtree
corruption; consider a stable prerequisite tag.

>     bpf: Free graph roots without taking the object lock
>
>     BPF list heads and rbtree roots can be protected by a resilient spin
>     lock. bpf_obj_free_fields() still requires a regular spin lock to
>     destroy either root. If the object only has a resilient lock, cleanup
>     warns and skips the root, leaking the references held by the container.
>     Surviving refcounted nodes also retain their old owner.
>
>     Since a3a81d247651 ("bpf: Cancel special fields on map value recycle"),
>     map update and delete paths no longer drain roots while programs can
>     still access the value. The remaining root cleanup runs at map
>     teardown, in the memory allocator's element destructor, or after the
>     last owning reference to a BPF object has been dropped. No BPF program
>     can reach the root at that point.
>
>     Drop the lock argument from the two root destructors and drain both
>     containers without taking a lock. Clear each node's linkage before
>     publishing a NULL owner, then drop the container's reference. Keep
>     accepting graph roots protected by either kind of lock.
>
>     Fixes: 0de2046137f9 ("bpf: Implement verifier support for rqspinlock")
>     Suggested-by: Alexei Starovoitov <ast@kernel.org>
>     Link: https://lore.kernel.org/bpf/DN4SNHSNQ7E8.1Q1SW1CKDHLZS@gmail.com/
>     Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

The lockless drain is only safe because of a3a81d247651, but the Fixes: tag
points at 0de2046137f9, which makes stable kernels from v6.15 onward
backport candidates, and many of them will not contain a3a81d247651.

Before a3a81d247651, the update and delete paths called
bpf_obj_free_fields() on live elements, for example in
array_map_update_elem():

    copy_map_value(map, val, value);
    bpf_obj_free_fields(array->map.record, val);

The old htab check_and_free_fields() did the same from htab_elem_free(),
free_htab_elem() and htab_lru_map_delete_node().

On those paths another CPU can run a BPF program holding
bpf_spin_lock(&val->lock) inside bpf_list_push_front(&val->head, ...) or
bpf_rbtree_add().  The object lock was the only thing serialising that
program against the drain.

Without a3a81d247651, can list_for_each_safe()/list_del_init() and the
rb_root reset in bpf_list_head_free()/bpf_rb_root_free() run concurrently
with __bpf_list_add()/__bpf_rbtree_add() on the same root?  That would
corrupt the list or tree and could free nodes still in use, turning a
reference leak into memory corruption on a backport.

Should the commit message mark a3a81d247651 as a stable prerequisite, for
example:

  Cc: stable@vger.kernel.org # 6.15.x: a3a81d247651: bpf: Cancel special fields on map value recycle

Backport selection keys on the Fixes: tag, so it would not otherwise see the
dependency.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50520912687
--===============7637820415209241244==--
